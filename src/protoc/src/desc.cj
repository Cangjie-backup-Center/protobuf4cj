package protoc

class DescInfo {
    DescInfo(
        let file: FileDescriptorProto,
        let schema: DescriptorProto,
        let path: Int,
        let paths: ArrayList<Int>
    ) {}
}
