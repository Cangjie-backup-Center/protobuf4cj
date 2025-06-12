package gen

func fileDesc(b64: String, imports: ?Array<DescFile>): DescFile {
    let root = FileDescriptorProto.fromBytes(Base64Util.urlDecode2Byte(b64))
    //   root.messageType.forEach(restoreJsonNames) // TODO
    if (let Some(imports) <- imports) {
        for (i in imports) {
            root.dependency.append(i.proto.name)
        }
    }
    let reg = createFileRegistry(
        root,
        {
            protoFileName =>
            let arr = imports ?? return None
            arr |> filter {f => f.proto.name == protoFileName} |> first
        }
    )
    // biome-ignore lint/style/noNonNullAssertion: non-null assertion because we just created the registry from the file we look up
    return reg.getFile(root.name).getOrThrow()
}
