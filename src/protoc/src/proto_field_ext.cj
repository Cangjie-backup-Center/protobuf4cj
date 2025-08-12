package protoc

extend FieldDescriptorProto{
    prop innerName:String{
        // get(){"p_${this.name}"}
        get(){this.propName}
    }
}

extend OneofDescriptorProto{
    prop innerName:String{
        // get(){"p_${this.name}"}
        get(){getMessagePropName(name)}
    }
}