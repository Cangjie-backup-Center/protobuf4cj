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
    let sinit = genStaticInit(cd)
    let fromJSValue = genFromJSValue(cd)
    let toJSValue = genToJSValue(cd)
    let toArkTsType = genToArkTsType()
    cd.body.decls.add(all: [sinit, fromJSValue, toJSValue, toArkTsType])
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

func genUtilFuncs(pkgName: String): ?Decls {
    if (isAddedGenClazz(pkgName)) {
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

func genStaticInit(cd: ClassDecl): FuncDecl {
    let clazzIdentLit = Token(TokenKind.STRING_LITERAL, cd.identifier.value)
    let jsCtor = genJsCtor(cd)
    let exprs = genAddMemberExprs(cd)
    let exprsTokens = convert2Tokens(exprs)
    FuncDecl(quote(static init() {
        JSModule.registerClass($(clazzIdentLit)) { context =>
            let clazz = context.clazz() $(jsCtor)
            $(exprsTokens)
            clazz
        }
    }))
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

func genAddMemberExprs(cd: ClassDecl): Exprs {
    cd.body.decls |> filter { decl: Decl =>
        if (!decl.hasModifier(TokenKind.PUBLIC)) {
            false
        } else if (isUnSupportedDecl(decl)) {
            false
        } else {
            true
        }
    } |> map<Decl, Expr> { decl: Decl =>
        setAccessModifier(decl, TokenKind.PRIVATE)
        if (let Some(vd) <- (decl as VarDecl)) {
            genAddMemberExpr4VarDecl(vd, cd.identifier)
        } else if (let Some(pd) <- (decl as PropDecl)) {
            genAddMemberExpr4PropDecl(pd, cd.identifier)
        } else if (let Some(fd) <- (decl as FuncDecl)) {
            genAddMemberExpr4FuncDecl(fd, cd.identifier)
        } else {
            throw Exception("Unsupported declaration type in PbMessage: " + decl.toTokens().toString())
        }
    } |> collectArrayList
}

func genAddMemberExpr4VarDecl(vd: VarDecl, outerDeclIdent: Token): Expr {
    let isLet = vd.hasModifier(TokenKind.LET)
    let varName = Token(TokenKind.STRING_LITERAL, vd.identifier.value)
    let getter = genGetter(vd, outerDeclIdent)
    CallExpr(if (isLet) {
        quote(clazz.addAccessor($(varName), getter: $(getter)))
    } else {
        let setter = genSetter(vd, outerDeclIdent)
        quote(clazz.addAccessor($(varName), getter: $(getter), setter: $(setter)))
    })
}

func genAddMemberExpr4PropDecl(pd: PropDecl, outerDeclIdent: Token): Expr {
    let isMut = pd.hasModifier(TokenKind.MUT)
    let varName = Token(TokenKind.STRING_LITERAL, pd.identifier.value)
    let getter = genGetter(pd, outerDeclIdent)
    CallExpr(if (isMut) {
        let setter = genSetter(pd, outerDeclIdent)
        quote(clazz.addAccessor($(varName), getter: $(getter), setter: $(setter)))
    } else {
        quote(clazz.addAccessor($(varName), getter: $(getter)))
    })
}

func genGetter(decl: Decl, outerDeclIdent: Token): Expr {
    let fieldIdent = decl.identifier
    let RET = genProcessCjValue(fieldIdent, getTypeOfDecl(decl))
    TrailingClosureExpr(quote(context.function() { context: JSContext, callInfo: JSCallInfo =>
        let clazz = getClazz<$(outerDeclIdent)>(context, callInfo)
        $(RET)
        RET.toJSValue(context)
    }))
}

func genProcessCjValue(fieldIdent: Token, declTy: TypeNode): Decl {
    VarDecl(if (isProtoScalarType(declTy) || isProtoMessageType(declTy)) {
        quote(let RET = clazz.$(fieldIdent))
    } else if (isProtoBytesType(declTy)) {
        quote(let RET = clazz.$(fieldIdent).toArray())
    } else if (isProtoRepeatedScalarType(declTy)) {
        let eleTypeIdent = getEleTypeIdentOfArray(declTy)
        quote(let RET = JSArrayEx<$(eleTypeIdent)>(clazz.$(fieldIdent).toArray())})
    } else if (isProtoMapTypeWithStringKeys(declTy)) {
        let (_, vTypeIdent) = getKVTypeIdentOfMap(declTy)
        quote(let RET = JSHashMapEx<String, $(vTypeIdent)>(clazz.$(fieldIdent).toHashMap()))
    } else if (isProtoMapTypeWithNonStringKeys(declTy)) {
        let (_, vTypeIdent) = getKVTypeIdentOfMap(declTy)
        quote(let RET = JSHashMapEx<String, $(vTypeIdent)>(clazz.$(fieldIdent).toHashMap() |> map { item => (item[0].toString(), item[1])} |> collectHashMap))
    } else {
        throw Exception("Unsupported declaration type for getter: " + declTy.toTokens().toString())
    })
}

func genSetter(decl: Decl, outerDeclIdent: Token): Expr {
    let fieldIdent = decl.identifier
    let value = genProcessJsValue(fieldIdent, getTypeOfDecl(decl))
    TrailingClosureExpr(quote(context.function() { context: JSContext, callInfo: JSCallInfo =>
        let clazz = getClazz<$(outerDeclIdent)>(context, callInfo)
        $(value)
        clazz.$(fieldIdent) = value
        context.undefined().toJSValue()
    }))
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

func genAddMemberExpr4FuncDecl(fd: FuncDecl, outerDeclIdent: Token): Expr {
    let funcIdent = fd.identifier
    let funcName = Token(TokenKind.STRING_LITERAL, fd.identifier.value)
    CallExpr(quote(clazz.addMethod($(funcName), context.function() { context: JSContext, callInfo: JSCallInfo =>
        let clazz = getClazz<$(outerDeclIdent)>(context, callInfo)
        let RET = clazz.$(funcIdent)()
        RET.toJSValue(context)
    })))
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
