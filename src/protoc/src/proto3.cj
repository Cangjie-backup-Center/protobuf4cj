/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights reserved.
 */
// gencode for proto3

package protoc

/* field variable define */
func getFieldVarDefine(field: FieldDescriptorProto) {
    match {
        case field.type_ == TYPE_MESSAGE && field.typeName.endsWith(">") => "var ${field.innerName}: ${field.typeName}"
        case field.label == LABEL_REPEATED && field.type_ == TYPE_MESSAGE => "var ${field.innerName}: RepeatedMessage<${field.shortTypeName}>"
        case field.label == LABEL_REPEATED => "var ${field.innerName}: RepeatedField<${typeConvert(field)}>"
        case field.type_ == TYPE_MESSAGE => "var ${field.innerName}: PbMessage<${field.shortTypeName}>"
        case _ => "var ${field.innerName}: ${typeConvert(field)}"
    }
}

/* field variable default */
func getFieldVarDefault(field: FieldDescriptorProto) {
    match {
        case field.type_ == TYPE_MESSAGE && field.typeName.endsWith(">") => "MapField<${field.typeName[field.typeName.indexOf("<").getOrThrow() + 1 .. field.typeName.size - 1]}> = MapField()"
        case field.label == LABEL_REPEATED && field.type_ == TYPE_BYTES => "Array<Bytes> = []"
        case field.label == LABEL_REPEATED => "Array<${typeConvert(field)}> = []"
        case field.type_ == TYPE_MESSAGE => "Option<${field.shortTypeName}> = None"
        case _ => "${typeConvert(field)} = ${initValue(field)}"
    }
}

/* field variable init */
func getFieldVarInit(field: FieldDescriptorProto) {
    let name = field.propName
    match {
        case field.type_ == TYPE_MESSAGE && field.typeName.endsWith(">") => "${field.innerName} = ${field.typeName}(${name})"
        case field.label == LABEL_REPEATED && field.type_ == TYPE_MESSAGE => "${field.innerName} = RepeatedMessage<${field.shortTypeName}>(${name})"
        case field.label == LABEL_REPEATED && field.type_ == TYPE_BYTES => "${field.innerName} = RepeatedField<BytesSlice>(${name}.size) { _i => BytesSlice(${name}[_i]) }"
        case field.label == LABEL_REPEATED => "${field.innerName} = RepeatedField<${typeConvert(field)}>(${name})"
        case field.type_ == TYPE_MESSAGE => "${field.innerName} = PbMessage<${field.shortTypeName}>(${name})"
        case _ => "${field.innerName} = ${name}"
    }
}

/* field variable init from src builder */
func getFieldVarInitSrc(field: FieldDescriptorProto) {
    let name = field.innerName
    match {
        case field.type_ == TYPE_MESSAGE && field.typeName.endsWith(">") => "${name} = ${field.typeName}(src.${name})"
        case field.label == LABEL_REPEATED && field.type_ == TYPE_MESSAGE => "${name} = RepeatedMessage<${field.shortTypeName}>(src.${name})"
        case field.label == LABEL_REPEATED && field.type_ == TYPE_BYTES => "${name} = RepeatedField<BytesSlice>(src.${name}.size) { _i => BytesSlice(src.${name}[_i]) }"
        case field.label == LABEL_REPEATED => "${name} = RepeatedField<${typeConvert(field)}>(src.${name})"
        case field.type_ == TYPE_MESSAGE => "${field.innerName} = PbMessage(src.${name})"
        case _ => "${field.innerName} = src.${name}"
    }
}

/* field variable init from json */
func getFieldVarInitJson(field: FieldDescriptorProto) {
}

/* field is not empty expr */
func getFieldNoEmptyExpr(field: FieldDescriptorProto) {
    /* repeated fields */
    if (field.label == LABEL_REPEATED) {
        return "!${field.innerName}.isEmpty()"
    }

    if (field.type_ == TYPE_MESSAGE) {
        return "let Some(_v) <- ${field.innerName}.nonEmptyData()"
    }

    /* normal fields */
    namedNoEmpty("${field.innerName}", field)
}




/* field pack expr */
func getFieldPackExpr(field: FieldDescriptorProto) {
    let name = field.innerName

    /* map */
    if (field.type_ == TYPE_MESSAGE && field.typeName.endsWith(">")) {
        let ek = field.mapEntry[0]
        let ev = field.mapEntry[1]
        return "for ((_k, _v) in ${name}) { ${packTagOut(field.number, PREFIXED)}; var _s = 0; if (${namedNoEmpty("_k", ek)}) { _s += 1 + ${namedSize("_k", ek)} }; if (${namedNoEmpty("_v", ev)}) { _s += 1 + ${namedSize("_v", ev)} }; out.packVarint(_s); if (${namedNoEmpty("_k", ek)}) { ${namedPack("_k", ek)} }; if (${namedNoEmpty("_v", ev)}) { ${namedPack("_v", ev)} } }"
    }

    /* normal fields */
    if (field.label != LABEL_REPEATED) {
        return match (field.type_) {
            case TYPE_MESSAGE => "${packTagOut(field.number, PREFIXED)}; out.packVarint(_v.size); _v.pack(out)"
            case _ => namedPack("${field.innerName}", field)
        }
    }

    /* packed repeated fields */
    if (field.hasOptions && field.options.hasPacked && field.options.packed) {
        return "${packTagOut(field.number, PREFIXED)}; " + match (field.type_) {
            case TYPE_BOOL => "out.packVarint(${name}.size); for (_i in ${name}) { out.packBool(_i) }"
            case TYPE_DOUBLE | TYPE_FIXED64 | TYPE_SFIXED64 => "out.packVarint(8 * ${name}.size); for (_i in ${name}) { out.packFixed(_i) }"
            case TYPE_FIXED32 | TYPE_SFIXED32 | TYPE_FLOAT => "out.packVarint(4 * ${name}.size); for (_i in ${name}) { out.packFixed(_i) }"
            case TYPE_SINT32 | TYPE_SINT64 => "var _s = 0; for (_i in ${name}) { _s += sintSize(_i) }; out.packVarint(_s); for (_i in ${name}) { out.packSInt(_i) }"
            case TYPE_ENUM => "var _s = 0; for (_i in ${name}) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in ${name}) { out.packVarint(_i) }"
            case _ => "var _s = 0; for (_i in ${name}) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in ${name}) { out.packVarint(_i) }"
        }
    }

    /* repeated fields */
    match (field.type_) {
        case TYPE_BOOL => "for (_i in ${name}) { ${packTagOut(field.number, VARINT)}; out.packBool(_i) }"
        case TYPE_DOUBLE | TYPE_FIXED64 | TYPE_SFIXED64 => "for (_i in ${name}) { ${packTagOut(field.number, BIT64)}; out.packFixed(_i) }"
        case TYPE_FIXED32 | TYPE_SFIXED32 | TYPE_FLOAT => "for (_i in ${name}) { ${packTagOut(field.number, BIT32)}; out.packFixed(_i) }"
        case TYPE_STRING | TYPE_BYTES => "for (_i in ${name}) { ${packTagOut(field.number, PREFIXED)}; out.packBin(_i) }"
        case TYPE_MESSAGE => "for (_i in ${name}) { ${packTagOut(field.number, PREFIXED)}; out.packVarint(_i.size); _i.pack(out) }" /* for performance */
        case TYPE_SINT32 | TYPE_SINT64 => "for (_i in ${name}) { ${packTagOut(field.number, VARINT)}; out.packSInt(_i) }"
        case TYPE_ENUM => "for (_i in ${name}) { ${packTagOut(field.number, VARINT)}; out.packVarint(_i) }"
        case _ => "for (_i in ${name}) { ${packTagOut(field.number, VARINT)}; out.packVarint(_i) }"
    }
}

/* field unpack expr */
func getFieldUnpackExpr(field: FieldDescriptorProto) {
    let name: String = field.innerName

    /* map */
    if (field.type_ == TYPE_MESSAGE && field.typeName.endsWith(">")) {
        let ek = field.mapEntry[0]
        let ev = field.mapEntry[1]
        return "let _s = subReader(src); " +
        "var _k = ${initValue(ek)}; " +
        "var _v = ${initValue(ev)}; " +
        "while (!_s.isEmpty()) { " +
            "match (_s.parseTag()[0]) { " +
                "case 1 => ${namedParseSrc("_k", "_s", ek)} " +
                "case 2 => ${namedParseSrc("_v", "_s", ev)} " +
                "case _ => throw ParseValueExecption(\"map\") " +
            "} " +
        "}; " +
        "s_add(${name}, _k, _v)"
    }

    /* normal fields */
    if (field.label != LABEL_REPEATED) {
        return match (field.type_) {
            case TYPE_MESSAGE => "${field.innerName}.getOrDefault(this).unpack(subReader(src))"
            case _ => namedParseSrc("${field.innerName}", "src", field)
        }
    }

    /* repeated fields */
    return match (field.type_) {
        case TYPE_MESSAGE => "s_add(${name}, src)"
        case TYPE_STRING => "s_add(${name}, src.parseString())"
        case TYPE_BYTES => "s_add(${name}, src.parseBytesSlice())"
        /* packable repeated fields */
        case _ => getRepeatedFieldsUnpackExpr(field, name)
    }
}

/* packable repeated fields */
func getRepeatedFieldsUnpackExpr(field: FieldDescriptorProto, name: String): String {
    /* packed repeated fields */
    let packed = "let _s = subReader(src); while (!_s.isEmpty()) { s_add(${name}, " +
    match (field.type_) {
        case TYPE_DOUBLE => "_s.parseFloat64()"
        case TYPE_FLOAT => "_s.parseFloat32()"
        case TYPE_INT64 => "_s.parseInt64()"
        case TYPE_UINT64 => "_s.parseUInt64()"
        case TYPE_INT32 => "_s.parseInt32()"
        case TYPE_UINT32 => "_s.parseUInt32()"
        case TYPE_ENUM => "(_s.parseInt32())"
        case TYPE_BOOL => "_s.parseBool()"
        case TYPE_FIXED64 => "_s.parseFixed64()"
        case TYPE_FIXED32 => "_s.parseFixed32()"
        case TYPE_SFIXED32 => "_s.parseSFixed32()"
        case TYPE_SFIXED64 => "_s.parseSFixed64()"
        case TYPE_SINT32 => "_s.parseSInt32()"
        case TYPE_SINT64 => "_s.parseSInt64()"
        case _ => throw Exception("UNSUPPORTED TYPE")
    } + ") }"

    /* repeated fields */
    let repeated = "s_add(${name}, " +
    match (field.type_) {
        case TYPE_DOUBLE => "src.parseFloat64()"
        case TYPE_FLOAT => "src.parseFloat32()"
        case TYPE_INT64 => "src.parseInt64()"
        case TYPE_UINT64 => "src.parseUInt64()"
        case TYPE_INT32 => "src.parseInt32()"
        case TYPE_UINT32 => "src.parseUInt32()"
        case TYPE_ENUM => "(src.parseInt32())"
        case TYPE_BOOL => "src.parseBool()"
        case TYPE_FIXED64 => "src.parseFixed64()"
        case TYPE_FIXED32 => "src.parseFixed32()"
        case TYPE_SFIXED32 => "src.parseSFixed32()"
        case TYPE_SFIXED64 => "src.parseSFixed64()"
        case TYPE_SINT32 => "src.parseSInt32()"
        case TYPE_SINT64 => "src.parseSInt64()"
        case _ => throw Exception("UNSUPPORTED TYPE")
    } + ")"

    return "if (_x[1] == PREFIXED) { ${packed} } else { ${repeated} }"
}


/* message class and member variable define */
func genCodeMessageFieldClass(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    append("\n")
    append("//@InteropV2[ArkTS]\npublic class ${typeName} <: MessageLite & TypedMessage<${typeName}> & JsonSerializable & JsonDeserializable<${typeName}> {\n")

    for (field in fields where !field.hasOneofIndex) {
        append("    ${getFieldVarDefine(field)}\n")
    }

    for ((name, field) in helper.oneofDecl) {
        append("    private var ${name}: ${typeName}_Oneof_${titleCase(name)}\n")
    }
}

/* message init */
func genCodeMessageFieldInit(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    /* init with named params */
    append("\n    init(")
    var flag = false
    for (field in fields where !field.hasOneofIndex) {
        if (flag) { append(",\n") } else { flag = true; append("\n") }
        append("        ${field.propName}!: ${getFieldVarDefault(field)}")
    }

    for ((name, _) in helper.oneofDecl) {
        if (flag) { append(",\n") } else { flag = true; append("\n") }
        let originName = name.replace("p_","")
        append("        ${getMessagePropName(originName)}!: ${typeName}_Oneof_${titleCase(name)} = ${typeName}_Oneof_${titleCase(name)}.None")
    }

    if (flag) {
        append("\n    ")
    }
    append(") {\n")

    for (field in fields where !field.hasOneofIndex) {
        append("        this.${getFieldVarInit(field)}\n")
    }

    for ((name, _) in helper.oneofDecl) {
        let originName = name.replace("p_","")
        append("        this.${name} = ${getMessagePropName(originName)}\n")
    }

    // append("        m_init()\n")
    append("    }\n")

}

/* message unpack */
func genCodeMessageFieldUnpack(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    append("\n")
    append("    public func unpack(src: BytesReader): Unit {\n")
    append("        while (!src.isEmpty()) {\n")
    append("            let _x = src.parseTag();log1(_x)\n")
    append("            match (_x[0]) {\n")

    for (field in fields where !field.hasOneofIndex) {
        append("                case ${field.number} => ${getFieldUnpackExpr(field)}\n")
    }

    for ((name, ofields) in helper.oneofDecl) {
        for (field in ofields) {
            append("                case ${field.number} => ${getOneofFieldUnapckExpr(typeName, name, field)}\n")
        }
    }

    append("                case _ => m_unknown(src, _x)\n")
    append("            }\n")
    append("        }\n")
    append("        markDirty()\n")
    append("    }\n")
}

/* message pack */
func genCodeMessageFieldPack(fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    append("\n")
    append("    //@InteropV2[ArkTS,Invisible]\n")
    append("    public func pack(out: BytesWriter): Unit {\n")

    append("        let outappend=out.append\n")
    for (field in fields where !field.hasOneofIndex) {
        append("        if (${getFieldNoEmptyExpr(field)}) { ${getFieldPackExpr(field)} }\n")
    }

    for ((name, ofields) in helper.oneofDecl) {
        append("        match (${name}) {\n")
        for (field in ofields) {
            append("            case ${enumCase(field.name)}(_v) => ${namedPack("_v", field)}\n")
        }
        append("            case _ => ()\n")
        append("        }\n")
    }
    append("        m_unknown(out)\n")
    append("    }\n")
}

/* message m_size */
func genCodeMessageFieldSize(fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    append("\n")
    append("    //@InteropV2[ArkTS,Invisible]\n")
    append("    protected func m_size(): Int64 {\n")
    append("        var _x = 0\n")

    /* normal fields size */
    for (field in fields where !field.hasOneofIndex) {
        append("        if (${getFieldNoEmptyExpr(field)}) { ${getFieldSizeExpr(field)} }\n")
    }

    /* oneof fields size */
    for ((name, ofields) in helper.oneofDecl) {
        append("        match (${name}) {\n")
        for (field in ofields) {
            append("            case ${enumCase(field.name)}(_v) => _x += ${tagSize(UInt32(field.number))} + ${namedSize("_v", field)}\n")
        }
        append("            case _ => ()\n        }\n")
    }

    append("        return _x\n")
    append("    }\n")
}
/* field size expr */
func getFieldSizeExpr(field: FieldDescriptorProto) {
    let name = field.propName
    let tsize = tagSize(UInt32(field.number))

    /* map */
    if (field.type_ == TYPE_MESSAGE && field.typeName.endsWith(">")) {
        let ek = field.mapEntry[0]
        let ev = field.mapEntry[1]
        return "for ((_k, _v) in ${name}) { var _s = 0; if (${namedNoEmpty("_k", ek)}) { _s += 1 + ${namedSize("_k", ek)} }; if (${namedNoEmpty("_v", ev)}) { _s += 1 + ${namedSize("_v", ev)} }; _x += ${tsize} + varintSize(_s) + _s }"
    }

    /* normal fields */
    if (field.label != LABEL_REPEATED) {
        return "_x += ${tsize} + " + match (field.type_) {
            case TYPE_MESSAGE => "binSize(_v)"
            case _ => namedSize("${field.propName}", field)
        }
    }

    /* packed repeated fields */
    if (field.hasOptions && field.options.hasPacked && field.options.packed) {
        return match (field.type_) {
            case TYPE_BOOL => "let _s = ${name}.size"
            case TYPE_DOUBLE | TYPE_FIXED64 | TYPE_SFIXED64 => "let _s = 8 * ${name}.size"
            case TYPE_FIXED32 | TYPE_SFIXED32 | TYPE_FLOAT => "let _s = 4 * ${name}.size"
            case TYPE_SINT32 | TYPE_SINT64 => "var _s = 0; for (_i in ${name}) { _s += sintSize(_i) }"
            case TYPE_ENUM => "var _s = 0; for (_i in ${name}) { _s += varintSize(_i) }"
            case _ => "var _s = 0; for (_i in ${name}) { _s += varintSize(_i) }"
        } + "; _x += ${tsize} + varintSize(_s) + _s"
    }

    /* repeated fields */
    match (field.type_) {
        case TYPE_BOOL => "_x += (${tsize} + 1) * ${name}.size"
        case TYPE_DOUBLE | TYPE_FIXED64 | TYPE_SFIXED64 => "_x += (${tsize} + 8) * ${name}.size"
        case TYPE_FIXED32 | TYPE_SFIXED32 | TYPE_FLOAT => "_x += (${tsize} + 4) * ${name}.size"
        case TYPE_BYTES | TYPE_STRING | TYPE_MESSAGE => "for (_i in ${name}) { _x += ${tsize} + binSize(_i) }"
        case TYPE_SINT32 | TYPE_SINT64 => "for (_i in ${name}) { _x += ${tsize} + sintSize(_i) }"
        case TYPE_ENUM => "for (_i in ${name}) { _x += ${tsize} + varintSize(_i) }"
        case _ => "for (_i in ${name}) { _x += ${tsize} + varintSize(_i) }"
    }
}

/* pack unpack */
func genInteropJsonFunc(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    helper.outbuf.append("""
@Interop[ArkTS] /*InteropJsonFunc*/
public func unpack${typeName}(bytes: Array<Byte>): String {
    return Bytes2Message2Json<${typeName}>(bytes)
}
@Interop[ArkTS] /*InteropJsonFunc*/
public func pack${typeName}(json: String): Array<Byte> {
    return Json2Message2Bytes<${typeName}>(json)
}
""")

    let specialFieldToJson=StringBuilder()
    let specialFieldFromJson=StringBuilder()
    for(field in fields){
        match(field.type_){
            case TYPE_BYTES=>
                specialFieldToJson.append("\n${' '*4*2}if(key=='${field.name}'){return Array.from(value)}")
                specialFieldFromJson.append("\n${' '*4*2}if(key=='${field.name}'){return new Uint8Array(value)}")
            case TYPE_INT64|TYPE_UINT64 => 
                specialFieldToJson.append("\n${' '*4*2}if(key=='${field.name}'){return value.toString()}")
                specialFieldFromJson.append("\n${' '*4*2}if(key=='${field.name}'){return BigInt(value)}")
            case _=>()
        }
    }

    helper.ts_head.append("import {${typeName}} from './${helper.dtsName}'\n")
    helper.ts_body.append("""
export function unpack${typeName}(bytes: ArrayBuffer): ${typeName}{
    return JSON.parse(cjLib.unpack${typeName}(bytes),(key,value)=>{${specialFieldFromJson}
        return value
    }) as ${typeName}
}
export function pack${typeName}(jsobj: ${typeName}): ArrayBuffer {
    return cjLib.pack${typeName}(JSON.stringify(jsobj,(key,value)=>{${specialFieldToJson}
        return value
    }))
}
""")
}

/* gen proto3 message codes */
func genCodeMessageField(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    // class and member variable define
    genCodeMessageFieldClass(typeName, fields, helper)

    // init define
    genCodeMessageFieldInit(typeName, fields, helper)

    // props define
    // genCodeMessageFieldProps(typeName, fields, helper)

    // func m_size
    genCodeMessageFieldSize(fields, helper)

    // func m_hashCode
    // genCodeMessageFieldHash(fields, helper)

    // func m_isEmpty
    // genCodeMessageFieldIsEmpty(typeName, fields, helper)

    // func m_clear
    // genCodeMessageFieldClear(fields, helper)

    // operator == !=
    // genCodeMessageFieldEquat(typeName, fields, helper)

    // func mergeFrom
    // genCodeMessageFieldMergeFrom(typeName, fields, helper)

    // func copyFrom
    // genCodeMessageFieldCopyFrom(typeName, fields, helper)

    // func clone
    // genCodeMessageFieldClone(typeName, helper)

    // func unpack
    genCodeMessageFieldUnpack(typeName, fields, helper)

    // func pack
    genCodeMessageFieldPack(fields, helper)

    // func toString
    // genCodeMessageFieldToString(fields, helper)

    // impl interface
    append(getImplIterfaceApi(typeName))

    // json
    append(getFromJson(typeName, fields, helper))
    append(getToJson(typeName, fields, helper))

    // message end
    append("}\n")

    // message builder
    // genCodeMessageBuilder(typeName, fields, helper)

    genInteropJsonFunc(typeName, fields, helper)
}