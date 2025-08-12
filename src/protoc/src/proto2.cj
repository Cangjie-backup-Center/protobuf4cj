/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights reserved.
 */
// gencode for proto2

package protoc

/* field variable define */
func getFieldVarDefine2(field: FieldDescriptorProto) {
    if (field.hasDefaultValue) {
        match (field.type_) {
            case TYPE_DOUBLE | TYPE_FLOAT => if (!field.defaultValue.contains(".")) { field.defaultValue = if (field.defaultValue[0] == b'-') { "-.${field.defaultValue[1 ..]}" } else { ".${field.defaultValue}" } }
            case TYPE_STRING => field.defaultValue = "\"${field.defaultValue}\""
            case TYPE_ENUM => field.defaultValue = getEnumItemName(field.defaultValue)
            case TYPE_BYTES => throw Exception("NOT SUPPORT BYTES DEFAULT VALUE")
            case _ => ()
        }
    }

    match {
        case field.label == LABEL_REPEATED => getFieldVarDefine(field)
        case field.type_ == TYPE_MESSAGE => "private var p_${field.name}: PbMessage<${field.typeName}>"
        case _ => "private var p_${field.name}: ?${typeConvert(field)}"
    }
}

/* field variable default */
func getFieldVarDefault2(field: FieldDescriptorProto) {
    match {
        case field.label == LABEL_REPEATED => getFieldVarDefault(field)
        case _ => "?${typeConvert(field)} = None"
    }
}

/* field variable init */
func getFieldVarInit2(field: FieldDescriptorProto) {
    match {
        case field.label == LABEL_REPEATED => getFieldVarInit(field)
        case field.type_ == TYPE_MESSAGE => "p_${field.name} = PbMessage<${field.typeName}>(${field.propName})"
        case field.hasDefaultValue => let pn = field.propName; "p_${field.name} = if (${pn} != ${field.defaultValue}) { ${pn} } else { None }"
        case _ => "p_${field.name} = ${field.propName}"
    }
}

/* field variable init from src builder */
func getFieldVarInitSrc2(field: FieldDescriptorProto) {
    match {
        case field.label == LABEL_REPEATED => getFieldVarInitSrc(field)
        case field.type_ == TYPE_MESSAGE => "p_${field.name} = PbMessage<${field.typeName}>(src.${field.propName})"
        case field.hasDefaultValue => let pn = field.propName; "p_${field.name} = if (src.${pn} != ${field.defaultValue}) { src.${pn} } else { None }"
        case _ => "p_${field.name} = src.${field.propName}"
    }
}

/* field unpack expr */
func getFieldUnpackExpr2(field: FieldDescriptorProto) {
    if (field.label == LABEL_REPEATED) {
        return getFieldUnpackExpr(field)
    }

    if (field.type_ == TYPE_MESSAGE) {
        return "p_${field.name}.getOrDefault(this).unpack(subReader(src))"
    }

    if (field.hasDefaultValue) {
        return namedParseSrc(field.propName, "src", field)
    }

    return namedParseSrc("p_${field.name}", "src", field)
}

/* normal field mut prop expr */
func getFieldPropVarExpr2(field: FieldDescriptorProto) {
    if (!field.hasDefaultValue) {
        return "get() { p_${field.name}.getOrThrow() } set(_x) { p_${field.name} = _x; markDirty() }"
    }

    return "get() { p_${field.name} ?? ${field.defaultValue} } set(_x) { p_${field.name} = if (_x == ${field.defaultValue}) { None } else { _x }; markDirty() }"
}

/* message class and member variable define */
func genCodeMessageFieldClass2(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    append("\n")
    append("public class ${typeName} <: MessageLite & TypedMessage<${typeName}> {\n")

    for (field in fields where !field.hasOneofIndex) {
        append("    ${getFieldVarDefine2(field)}\n")
    }

    for ((name, _) in helper.oneofDecl) {
        append("    private var p_${name}: ${typeName}_Oneof_${titleCase(name)}\n")
    }
}

/* message init */
func genCodeMessageFieldInit2(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    /* init with named params */
    append("\n    public init(")
    var flag = false
    for (field in fields where !field.hasOneofIndex) {
        if (flag) { append(",\n") } else { flag = true; append("\n") }
        append("        ${field.propName}!: ${getFieldVarDefault2(field)}")
    }

    for ((name, _) in helper.oneofDecl) {
        if (flag) { append(",\n") } else { flag = true; append("\n") }
        append("        ${getMessagePropName(name)}!: ${typeName}_Oneof_${titleCase(name)} = ${typeName}_Oneof_${titleCase(name)}.None")
    }

    if (flag) {
        append("\n    ")
    }
    append(") {\n")

    for (field in fields where !field.hasOneofIndex) {
        append("        this.${getFieldVarInit2(field)}\n")
    }

    for ((name, _) in helper.oneofDecl) {
        append("        this.p_${name} = ${getMessagePropName(name)}\n")
    }

    append("        m_init()\n")
    append("    }\n")

    /* init from builder */
    // append("\n    public init(src: ${typeName}__Builder) {\n")
    // for (field in fields where !field.hasOneofIndex) {
    //     append("        this.${getFieldVarInitSrc2(field)}\n")
    // }

    // for ((name, _) in helper.oneofDecl) {
    //     append("        this.p_${name} = src.${getMessagePropName(name)}\n")
    // }

    // append("        m_init()\n")
    // append("    }\n")

    /* m_init */
    append("\n    private func m_init():Unit {\n")

    for (field in fields where !field.hasOneofIndex) {
        if (field.label == LABEL_REPEATED) {
            append("        m_init(${field.propName})\n")
        } else if (field.type_ == TYPE_MESSAGE) {
            append("        if (let Some(_v) <- p_${field.name}.data) { m_init(_v) }\n")
        }
    }

    for ((name, _) in helper.oneofDecl) {
        append("        m_init(${getMessagePropName(name)})\n")
    }

    append("        m_innerInit()\n")
    append("    }\n")
}

/* message unpack */
func genCodeMessageFieldUnpack2(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    append("\n")
    append("    public func unpack(src: BytesReader): Unit {\n")
    append("        while (!src.isEmpty()) {\n")
    append("            let _x = src.parseTag()\n")
    append("            match (_x[0]) {\n")

    for (field in fields where !field.hasOneofIndex) {
        append("                case ${field.number} => ${getFieldUnpackExpr2(field)}\n")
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
func genCodeMessageFieldPack2(fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    append("\n")
    append("    public func pack(out: BytesWriter): Unit {\n")
    append("        check()\n")
    append("        let outappend=out.append\n")

    for (field in fields where !field.hasOneofIndex) {
        if (field.label == LABEL_REPEATED) {
            append("        if (!${field.propName}.isEmpty()) { ${getFieldPackExpr(field)} }\n")
        } else {
            append("        if (${(field)}) { ${namedPack("_v", field)} }\n")
        }
    }

    for ((name, ofields) in helper.oneofDecl) {
        append("        match (p_${name}) {\n")
        for (field in ofields) {
            append("            case ${enumCase(field.name)}(_v) => ${namedPack("_v", field)}\n")
        }
        append("            case _ => ()\n")
        append("        }\n")
    }
    append("        m_unknown(out)\n")
    append("    }\n")
}


/* gen proto2 message codes */
func genCodeMessageField2(typeName: String, fields: RepeatedMessage<FieldDescriptorProto>, helper: GenCodeHelper): Unit {
    let append: (String) -> Unit = helper.outbuf.append

    // class and member variable define
    genCodeMessageFieldClass2(typeName, fields, helper)

    // init define
    genCodeMessageFieldInit2(typeName, fields, helper)

    // props define
    // genCodeMessageFieldProps2(typeName, fields, helper)

    // func m_size
    // genCodeMessageFieldSize2(fields, helper)

    // func m_hashCode
    // genCodeMessageFieldHash2(fields, helper)

    // func m_isEmpty
    // genCodeMessageFieldIsEmpty2(fields, helper)

    // func m_clear
    // genCodeMessageFieldClear2(fields, helper)

    // operator == !=
    // genCodeMessageFieldEquat2(typeName, fields, helper)

    // func mergeFrom
    // genCodeMessageFieldMergeFrom2(typeName, fields, helper)

    // func copyFrom
    // genCodeMessageFieldCopyFrom2(typeName, fields, helper)

    // func clone
    // genCodeMessageFieldClone(typeName, helper)

    // func unpack
    genCodeMessageFieldUnpack2(typeName, fields, helper)

    // func check
    // genCodeMessageFieldCheck2(fields, helper)

    // func pack
    genCodeMessageFieldPack2(fields, helper)

    // func toString
    // genCodeMessageFieldToString2(fields, helper)

    // impl interface
    append(getImplIterfaceApi(typeName))

    // end
    append("}\n")

    // message builder
    // genCodeMessageBuilder2(typeName, fields, helper)
}