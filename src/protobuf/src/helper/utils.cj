macro package protobuf.helper

import std.ast.*
import std.collection.*
import std.unicode.UnicodeStringExtension
import std.sync.*

let mutex = Mutex()
let set = HashSet<String>()

func isAddedUtilFuncs(pkgName: String) {
    synchronized (mutex) {
        if (set.contains(pkgName)) {
            true
        } else {
            set.add(pkgName)
            false
        }
    }
}

func setAccessModifier(decl: Decl, kind: TokenKind) {
    let newModifiers = Modifiers(decl.modifiers.size + 1)
    newModifiers.add(Modifier(Token(kind, kind.toString().toLower())))
    newModifiers.add(all: decl.modifiers |> filter { m: Modifier =>
        match (m.keyword.kind) {
            case TokenKind.PUBLIC | TokenKind.PROTECTED | TokenKind.INTERNAL | TokenKind.PRIVATE => false
            case _ => true
        }
    } |> collectArray)
    decl.modifiers = newModifiers
}

func getRefType(typeName: String): TypeNode {
    let typeIdent = Token(TokenKind.IDENTIFIER, typeName)
    RefType(quote($(typeIdent)))
}

func addUpperBound(decl: Decl, tyNode: TypeNode, isClass!: Bool = true) {
    match (decl) {
        case v: ClassDecl => v.superTypes.add(tyNode, at: if (isClass) { 0 } else { v.superTypes.size })
        case v: StructDecl => v.superTypes.add(tyNode, at: if (isClass) { 0 } else { v.superTypes.size })
        case v: EnumDecl => v.superTypes.add(tyNode, at: if (isClass) { 0 } else { v.superTypes.size })
        case v: InterfaceDecl => v.superTypes.add(tyNode, at: if (isClass) { 0 } else { v.superTypes.size })
        case _ => ()
    }
}

func convert2Tokens<T>(exprs: ArrayList<T>, delimiter!: TokenKind = TokenKind.NL): Tokens where T <: Node {
    let tokens = Tokens()
    for (expr in exprs) {
        tokens.append(expr.toTokens())
        tokens.append(Token(delimiter))
    }
    tokens
}

func getTypeOfDecl(decl: Decl): TypeNode {
    match (decl) {
        case v: VarDecl => v.declType
        case v: PropDecl => v.declType
        case v: FuncDecl => v.declType
        case v: ClassDecl => RefType(Tokens(v.identifier))
        case v: StructDecl => RefType(Tokens(v.identifier))
        case v: EnumDecl => RefType(Tokens(v.identifier))
        case v: InterfaceDecl => RefType(Tokens(v.identifier))
        case v: TypeAliasDecl => RefType(Tokens(v.identifier))
        case v: FuncParam => v.paramType
        case _ => throw Exception("Unsupported declaration type: " + decl.toTokens().toString())
    }
}

// Check if a type node is a scalar type (except bytes) in Protobuf
func isProtoScalarType(tyNode: TypeNode): Bool {
    tyNode is PrimitiveType || isStringType(tyNode)
}

// Check if a type node is a string type
func isStringType(tyNode: TypeNode): Bool {
    if (let Some(rt) <- (tyNode as RefType)) {
        rt.identifier.value == "String" && rt.typeArguments.isEmpty()
    } else {
        false
    }
}

// Check if a type node is a bytes type in Protobuf
func isProtoBytesType(tyNode: TypeNode): Bool {
    if (let Some(rt) <- (tyNode as RefType)) {
        rt.identifier.value == "BytesSlice" && rt.typeArguments.isEmpty()
    } else {
        false
    }
}

// Check if a type node is a message type in Protobuf
func isProtoMessageType(tyNode: TypeNode): Bool {
    !isProtoScalarType(tyNode) && !isProtoBytesType(tyNode) && !isProtoRepeatedType(tyNode) &&
    !isProtoMapType(tyNode)
}

// Check if a type node is a repeated type in Protobuf
func isProtoRepeatedType(tyNode: TypeNode): Bool {
    if (let Some(rt) <- (tyNode as RefType)) {
        (rt.identifier.value == "RepeatedField" || rt.identifier.value == "RepeatedMessage") && rt.typeArguments.size == 1
    } else {
        false
    }
}

// Check if a type node is a map type in Protobuf
func isProtoMapType(tyNode: TypeNode): Bool {
    if (let Some(rt) <- (tyNode as RefType)) {
        (rt.identifier.value == "MapField" || rt.identifier.value == "MapMessage") && rt.typeArguments.size == 2
    } else {
        false
    }
}

// Check if a type node is a repeated scalar type (except bytes) in Protobuf
func isProtoRepeatedScalarType(tyNode: TypeNode): Bool {
    if (let Some(rt) <- (tyNode as RefType)) {
        rt.identifier.value == "RepeatedField" && rt.typeArguments.size == 1 && isProtoScalarType(rt.typeArguments[0])
    } else {
        false
    }
}

// Check if a type node is a repeated message type in Protobuf
func isProtoRepeatedMessageType(tyNode: TypeNode): Bool {
    if (let Some(rt) <- (tyNode as RefType)) {
        rt.identifier.value == "RepeatedMessage" && rt.typeArguments.size == 1
    } else {
        false
    }
}

// Check if a type node is a map type with scalar type values in Protobuf
func isProtoMapScalarType(tyNode: TypeNode): Bool {
    throw Exception("isProtoMapScalarType is not implemented yet")
}

// Check if a type node is a map type with message type values in Protobuf
func isProtoMapMessageType(tyNode: TypeNode): Bool {
    throw Exception("isProtoMapMessageType is not implemented yet")
}

// Check if a type node is a map type with string keys in Protobuf
func isProtoMapTypeWithStringKeys(tyNode: TypeNode): Bool {
    if (isProtoMapType(tyNode)) {
        let rt = tyNode.asRefType()
        isStringType(rt.typeArguments[0])
    } else {
        false
    }
}

// Check if a type node is a map type with non-string keys in Protobuf
func isProtoMapTypeWithNonStringKeys(tyNode: TypeNode): Bool {
    if (isProtoMapType(tyNode)) {
        let rt = tyNode.asRefType()
        !isStringType(rt.typeArguments[0])
    } else {
        false
    }
}

// Check if a type node is a map type with bytes values in Protobuf
func isProtoMapTypeWithBytesValues(tyNode: TypeNode): Bool {
    if (isProtoMapType(tyNode)) {
        let rt = tyNode.asRefType()
        isProtoBytesType(rt.typeArguments[1])
    } else {
        false
    }
}

func getEleTypeIdentOfArray(tyNode: TypeNode): Token {
    if (let Some(rt) <- (tyNode as RefType) && rt.typeArguments.size == 1) {
        getTypeIdentFromTypeNode(rt.typeArguments[0])
    } else {
        throw Exception("Unsupported type node for array element type: " + tyNode.toTokens().toString())
    }
}

func getKVTypeIdentOfMap(tyNode: TypeNode): (Token, Token) {
    if (let Some(rt) <- (tyNode as RefType) && rt.typeArguments.size == 2) {
        let keyIdent = getTypeIdentFromTypeNode(rt.typeArguments[0])
        let valueIdent = getTypeIdentFromTypeNode(rt.typeArguments[1])
        (keyIdent, valueIdent)
    } else {
        throw Exception("Unsupported type node for map key-value types: " + tyNode.toTokens().toString())
    }
}

func getTypeIdentFromTypeNode(tyNode: TypeNode): Token {
    match (tyNode) {
        case pt: PrimitiveType => pt.keyword
        case rt: RefType => rt.identifier
        case _ => throw Exception("Unsupported type node: " + tyNode.toTokens().toString())
    }
}

func getPackageName(attr: Tokens): String {
    for (tk in attr) {
        if (tk.kind == TokenKind.STRING_LITERAL) {
            return tk.value
        }
    }
    ""
}

func isUnSupportedDecl(decl: Decl): Bool {
    if (let Some(fd) <- (decl as FuncDecl)) {
        fd.keyword.kind == TokenKind.INIT || fd.hasModifier(TokenKind.STATIC)
    } else {
        false
    }
}

func inBlackList(decl: Decl): Bool {
    if (let Some(fd) <- (decl as FuncDecl)) {
        let funcname = fd.identifier.value
        funcname == "pack" || funcname == "unpack" || funcname == "fromBytes"
    } else {
        false
    }
}

extend Decl {
    func hasModifier(kind: TokenKind): Bool {
        modifiers |> any { m: Modifier => m.keyword.kind == kind }
    }
}

extend TypeNode {
    func asRefType(): RefType {
        (this as RefType).getOrThrow() { =>
            throw Exception("Expected RefType, but got: " + this.toTokens().toString())
        }
    }

    func asPrimitiveType(): PrimitiveType {
        (this as PrimitiveType).getOrThrow() { =>
            throw Exception("Expected PrimitiveType, but got: " + this.toTokens().toString())
        }
    }
}
