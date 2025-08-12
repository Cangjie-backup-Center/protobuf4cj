package protoc

extend FieldDescriptorProto {
    prop innerName: String {
        // get(){"p_${this.name}"}
        get() {
            this.propName
        }
    }
    prop enumCaseName: String {
        get() {
            enumCase(name)
        }
    }
    prop pType0: String {
        get() {
            let name = propName
            match {
                case type_ == TYPE_MESSAGE && typeName.endsWith(">") => "${typeName}"
                case label == LABEL_REPEATED && type_ == TYPE_MESSAGE => "${shortTypeName}"
                case label == LABEL_REPEATED && type_ == TYPE_BYTES => "BytesSlice"
                case label == LABEL_REPEATED => "${typeConvert(this)}"
                case type_ == TYPE_MESSAGE => "${shortTypeName}"
                case _ => "${name}"
            }
        }
    }
    prop pType1: String {
        get() {
            let name = propName
            match {
                case type_ == TYPE_MESSAGE && typeName.endsWith(">") => "${typeName}"
                case label == LABEL_REPEATED && type_ == TYPE_MESSAGE => "RepeatedMessage<${shortTypeName}>"
                case label == LABEL_REPEATED && type_ == TYPE_BYTES => "RepeatedField<BytesSlice>"
                case label == LABEL_REPEATED => "RepeatedField<${typeConvert(this)}>"
                case type_ == TYPE_MESSAGE => "PbMessage<${shortTypeName}>"
                case _ => "${name}"
            }
        }
    }
}

extend OneofDescriptorProto {
    prop innerName: String {
        // get(){"p_${this.name}"}
        get() {
            getMessagePropName(name)
        }
    }
}
