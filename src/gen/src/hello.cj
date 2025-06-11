package gen

let file_hello: FileDescriptorProto = FileDescriptorProto.fromBytes(
    Base64Util.urlDecode2Byte("CgtoZWxsby5wcm90byIdCgxIZWxsb1JlcXVlc3QSDQoFTmFtZTEYASABKAliBnByb3RvMw"))
let HelloRequestSchema:DescFile = messageDesc(file_hello)

class HelloRequest <: Message {
    public var Name1: String = ''
}
