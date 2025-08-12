package protoc

extend FieldDescriptorProto{
    prop innerName:String{
        // get(){"p_${this.name}"}
        get(){this.propName}
    }
    prop enumCaseName:String{
        get(){enumCase(name)}
    }
}

extend OneofDescriptorProto{
    prop innerName:String{
        // get(){"p_${this.name}"}
        get(){getMessagePropName(name)}
    }
}