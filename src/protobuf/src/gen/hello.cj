package protobuf.gen

let file_hello: DescFile = fileDesc("CgtoZWxsby5wcm90byIdCgxIZWxsb1JlcXVlc3QSDQoFTmFtZTEYASABKAliBnByb3RvMw")
let HelloRequestSchema: DescMessage = messageDesc<HelloRequest>(file_hello, 0)

class HelloRequest <: Message {
    public var Name1: String = ''
}
