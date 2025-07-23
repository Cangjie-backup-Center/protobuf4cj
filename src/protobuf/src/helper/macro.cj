macro package protobuf.helper

import std.ast.*
import std.collection.*

public macro PbMessage(input: Tokens): Tokens {
    quote(@PbMessageImpl[@sourcePackage()] $(input))
}

public macro PbMessageImpl(attr: Tokens, input: Tokens): Tokens {
    let pkgName = getPackageName(attr)
    let cd = try {
        (parseDecl(input) as ClassDecl).getOrThrow()
    } catch (e: ASTException | NoneValueException) {
        diagReport(DiagReportLevel.ERROR, input, "Expected a class declaration", "")
        return input
    }
    setAccessModifier(cd, TokenKind.INTERNAL)
    addUpperBound(cd, getRefType("JSInteropType<${cd.identifier.value}>"), isClass: false)
    let customClass = genCustomClass()
    let (sinit, decls) = genStaticInit(cd)
    let fromJSValue = genFromJSValue(cd)
    let toJSValue = genToJSValue(cd)
    let toArkTsType = genToArkTsType()
    cd.body.decls.add(all: [customClass, sinit, fromJSValue, toJSValue, toArkTsType])
    cd.body.decls.add(all: decls)
    if (let Some(decls) <- genUtilFuncs(pkgName)) {
        let ret = convert2Tokens(decls)
        ret.append(cd.toTokens())
        ret
    } else {
        cd.toTokens()
    }
}

public macro PbEnum(input: Tokens): Tokens {
    input
}

public macro PbEnumValue(input: Tokens): Tokens {
    input
}

func genCustomClass(): Decl {
    VarDecl(quote(private var customClass: Option<JSClass> = None))
}

func genUtilFuncs(pkgName: String): ?Decls {
    if (isAddedUtilFuncs(pkgName)) {
        None
    } else {
        Decls([
            FuncDecl(quote(func getClazz<T>(context: JSContext, callInfo: JSCallInfo): T where T <: SharedObject {
                toCJValue<T>(context, callInfo.thisArg)
            })),
            FuncDecl(quote(func toCJValue<T>(context: JSContext, value: JSValue): T where T <: SharedObject {
                let jsObj = value.asObject(context)
                let jsExt = jsObj.getAttachInfo() ?? throw Exception("class: get external failed")
                jsExt.cast<T>() ?? throw Exception("class: get clazz failed")
            })),
            FuncDecl(quote(public func toJSValue<T>(context: JSContext, t: T, customClass: ?JSClass): JSValue where T <: SharedObject {
                let ext = context.external(t)
                let obj = customClass.getOrThrow().new().asObject()
                obj.attachCJObject(ext)
                obj.toJSValue()
            }))
        ])
    }
}

func genStaticInit(cd: ClassDecl): (FuncDecl, Decls) {
    let clazzIdentLit = Token(TokenKind.STRING_LITERAL, cd.identifier.value)
    let jsCtor = genJsCtor(cd)
    let (exprs, decls) = genAddMemberExprs(cd)
    let exprsTokens = convert2Tokens(exprs)
    let fd =FuncDecl(quote(static init() {
        JSModule.registerClass($(clazzIdentLit)) { context =>
            let clazz = context.clazz($(jsCtor))
            $(exprsTokens)
            clazz
        }
    }))
    (fd, decls)
}

func genJsCtor(cd: ClassDecl): LambdaExpr {
    let clazzIdent = cd.identifier
    LambdaExpr(quote({ context: JSContext, callInfo: JSCallInfo =>
        let clazz = $(clazzIdent)()
        let thisObj = callInfo.thisArg.asObject(context)
        let jsExt = context.external(clazz)
        thisObj.attachCJObject(jsExt)
        thisObj.toJSValue()
    }))
}

func genAddMemberExprs(cd: ClassDecl): (Exprs, Decls) {
    let decls = Decls()
    let exprs = cd.body.decls |> filter { decl: Decl =>
        if (!decl.hasModifier(TokenKind.PUBLIC)) {
            false
        } else if (isUnSupportedDecl(decl) || inBlackList(decl)) {
            false
        } else {
            true
        }
    } |> map<Decl, Expr> { decl: Decl =>
        setAccessModifier(decl, TokenKind.PRIVATE)
        if (let Some(vd) <- (decl as VarDecl)) {
            let (expr, decls_) = genAddMemberExpr4VarDecl(vd, cd.identifier)
            decls.add(all: decls_)
            expr
        } else if (let Some(pd) <- (decl as PropDecl)) {
            let (expr, decls_) = genAddMemberExpr4PropDecl(pd, cd.identifier)
            decls.add(all: decls_)
            expr
        } else if (let Some(fd) <- (decl as FuncDecl)) {
            let (expr, decl) = genAddMemberExpr4FuncDecl(fd, cd.identifier)
            decls.add(decl)
            expr
        } else {
            throw Exception("Unsupported declaration type in PbMessage: " + decl.toTokens().toString())
        }
    } |> collectArrayList
    (exprs, decls)
}

func genAddMemberExpr4VarDecl(vd: VarDecl, outerDeclIdent: Token): (Expr, Decls) {
    let isLet = vd.keyword.kind == TokenKind.LET
    let varName = Token(TokenKind.STRING_LITERAL, vd.identifier.value)
    let (getterArg, getter) = genGetter(vd, outerDeclIdent)
    let decls = Decls(2)
    decls.add(getter)
    let ce = CallExpr(if (isLet) {
        quote(clazz.addAccessor($(varName), getter: $(getterArg)))
    } else {
        let (setterArg, setter) = genSetter(vd, outerDeclIdent)
        decls.add(setter)
        quote(clazz.addAccessor($(varName), getter: $(getterArg), setter: $(setterArg)))
    })
    (ce, decls)
}

func genAddMemberExpr4PropDecl(pd: PropDecl, outerDeclIdent: Token): (Expr, Decls) {
    let isMut = pd.hasModifier(TokenKind.MUT)
    let varName = Token(TokenKind.STRING_LITERAL, pd.identifier.value)
    let (getterArg, getter) = genGetter(pd, outerDeclIdent)
    let decls = Decls(2)
    decls.add(getter)
    let ce = CallExpr(if (isMut) {
        let (setterArg, setter) = genSetter(pd, outerDeclIdent)
        decls.add(setter)
        quote(clazz.addAccessor($(varName), getter: $(getterArg), setter: $(setterArg)))
    } else {
        quote(clazz.addAccessor($(varName), getter: $(getterArg)))
    })
    (ce, decls)
}

func genGetter(decl: Decl, outerDeclIdent: Token): (Expr, Decl) {
    let RET = genProcessCjValue(decl.identifier, getTypeOfDecl(decl))
    let getterIdent = Token(TokenKind.IDENTIFIER, "`${decl.identifier.value}_getter`")
    let getter = FuncDecl(quote(private static func $(getterIdent)(context: JSContext, callInfo: JSCallInfo): JSValue {
        let clazz = getClazz<$(outerDeclIdent)>(context, callInfo)
        $(RET)
        RET.toJSValue(context)
    }))
    (CallExpr(quote(context.function($(getterIdent)))), getter)
}

func genProcessCjValue(fieldIdent: Token, declTy: TypeNode): Decl {
    VarDecl(if (isProtoScalarType(declTy) || isProtoMessageType(declTy)) {
        quote(let RET = clazz.$(fieldIdent))
    } else if (isProtoBytesType(declTy)) {
        quote(let RET = clazz.$(fieldIdent).toArray())
    } else if (isProtoRepeatedScalarType(declTy) || isProtoRepeatedMessageType(declTy)) {
        let eleTypeIdent = getEleTypeIdentOfArray(declTy)
        quote(let RET = JSArrayEx<$(eleTypeIdent)>(clazz.$(fieldIdent).toArray())})
    } else if (isProtoMapTypeWithStringKeys(declTy)) {
        if (isProtoMapTypeWithBytesValues(declTy)) {
            quote(let RET = JSHashMapEx<String, Bytes>(clazz.$(fieldIdent).toHashMap() |> map { item => (item[0], item[1].toArray())} |> collectHashMap))
        } else {
            let (_, vTypeIdent) = getKVTypeIdentOfMap(declTy)
            quote(let RET = JSHashMapEx<String, $(vTypeIdent)>(clazz.$(fieldIdent).toHashMap()))
        }
    } else if (isProtoMapTypeWithNonStringKeys(declTy)) {
        if (isProtoMapTypeWithBytesValues(declTy)) {
            quote(let RET = JSHashMapEx<String, Bytes>(clazz.$(fieldIdent).toHashMap() |> map { item => (item[0].toString(), item[1].toArray())} |> collectHashMap))
        } else {
            let (_, vTypeIdent) = getKVTypeIdentOfMap(declTy)
            quote(let RET = JSHashMapEx<String, $(vTypeIdent)>(clazz.$(fieldIdent).toHashMap() |> map { item => (item[0].toString(), item[1])} |> collectHashMap))
        }
    } else {
        throw Exception("Unsupported declaration type for getter: " + declTy.toTokens().toString())
    })
}

func genSetter(decl: Decl, outerDeclIdent: Token): (Expr, Decl) {
    let fieldIdent = decl.identifier
    let value = genProcessJsValue(fieldIdent, getTypeOfDecl(decl))
    let setterIdent = Token(TokenKind.IDENTIFIER, "`${decl.identifier.value}_setter`")
    let setter = FuncDecl(quote(private static func $(setterIdent)(context: JSContext, callInfo: JSCallInfo): JSValue {
        let clazz = getClazz<$(outerDeclIdent)>(context, callInfo)
        $(value)
        clazz.$(fieldIdent) = value
        context.undefined().toJSValue()
    }))
    (CallExpr(quote(context.function($(setterIdent)))), setter)
}

func genProcessJsValue(fieldIdent: Token, declTy: TypeNode): Decl {
    VarDecl(if (isProtoScalarType(declTy) || isProtoMessageType(declTy)) {
        let tyIdent = getTypeIdentFromTypeNode(declTy)
        quote(let value = $(tyIdent).fromJSValue(context, callInfo[0]))
    } else if (isProtoBytesType(declTy)) {
        quote(let value = BytesSlice(Bytes.fromJSValue(context, callInfo[0])))
    // } else if (isProtoRepeatedScalarType(declTy)) {
    //     let eleTypeIdent = getEleTypeIdentOfArray(declTy)
    //     quote(let value = JSArrayEx<$(eleTypeIdent)>(clazz.$(fieldIdent).toArray())})
    // } else if (isProtoMapTypeWithStringKeys(declTy)) {
    //     let (_, vTypeIdent) = getKVTypeIdentOfMap(declTy)
    //     quote(let value = JSHashMapEx<String, $(vTypeIdent)>(clazz.$(fieldIdent).toHashMap()))
    // } else if (isProtoMapTypeWithNonStringKeys(declTy)) {
    //     let (_, vTypeIdent) = getKVTypeIdentOfMap(declTy)
    //     quote(let value = JSHashMapEx<String, $(vTypeIdent)>(clazz.$(fieldIdent).toHashMap() |> map { item => (item[0].toString(), item[1])} |> collectHashMap))
    } else {
        throw Exception("Unsupported declaration type for setter: " + declTy.toTokens().toString())
    })
}

func genAddMemberExpr4FuncDecl(fd: FuncDecl, outerDeclIdent: Token): (Expr, Decl) {
    let funcIdent = fd.identifier
    let funcWrapperIdent = Token(TokenKind.IDENTIFIER, "`${fd.identifier.value}_wrapper`")
    let (args, argIdents) = processFuncArgs(fd)
    let funcWrapper = FuncDecl(quote(private static func $(funcWrapperIdent)(context: JSContext, callInfo: JSCallInfo): JSValue {
        let clazz = getClazz<$(outerDeclIdent)>(context, callInfo)
        $(args)
        let RET = clazz.$(funcIdent)($(argIdents))
        RET.toJSValue(context)
    }))
    let funcName = Token(TokenKind.STRING_LITERAL, fd.identifier.value)
    (CallExpr(quote(clazz.addMethod($(funcName), context.function($(funcWrapperIdent))))), funcWrapper)
}

func processFuncArgs(fd: FuncDecl): (Tokens, Tokens) {
    if (fd.funcParams.size == 0) {
        (Tokens(), Tokens())
    } else {
        let args = Tokens()
        let argIdents = Tokens()
        for ((i, param) in enumerate(fd.funcParams)) {
            let argTy = getTypeOfDecl(param)
            let argIdent = Token(TokenKind.IDENTIFIER, "arg${i}")
            args.append(quote(let $(argIdent) = $(argTy).fromJSValue(callInfo[$(i)])))
            args.append(Token(TokenKind.NL))
            argIdents.append(argIdent)
            argIdents.append(Token(TokenKind.COMMA))
        }
        args.remove(args.size - 1) // Remove the last newline
        argIdents.remove(argIdents.size - 1) // Remove the last comma
        (args, argIdents)
    }
}

func genFromJSValue(cd: ClassDecl): FuncDecl {
    let clazzIdent = cd.identifier
    let clazzIdentLit = Token(TokenKind.STRING_LITERAL, cd.identifier.value)
    FuncDecl(quote(public static func fromJSValue(context: JSContext, value: JSValue): $(clazzIdent) {
        toCJValue<$(clazzIdent)>(context, value)
    }))
}

func genToJSValue(cd: ClassDecl): FuncDecl {
    let clazzIdent = cd.identifier
    FuncDecl(quote(public func toJSValue(context: JSContext): JSValue {
        toJSValue<$(clazzIdent)>(context, this, customClass)
    }))
}

func genToArkTsType(): FuncDecl {
    FuncDecl(quote(public static func toArkTsType(): String {
        "class"
    }))
}
