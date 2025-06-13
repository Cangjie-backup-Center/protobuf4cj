package protoc

import stdx.encoding.base64.*

extend FileDescriptorProto{
    prop shortName:String{
        get(){this.name[..name.size-6]} // trimEnd(".proto")
    }
}