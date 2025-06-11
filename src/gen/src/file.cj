package gen

func fileDesc(b64: String, imports: ?Array<DescFile>): DescFile {
    const root = FileDescriptorProto.fromBytes(Base64Util.urlDecode2Byte(b64))
    //   root.messageType.forEach(restoreJsonNames) // TODO
    if (let Some(imports) <- imports) {
        for (i in imports) {
            root.dependency.append(i.proto.name)
        }
    }
    //   const reg = createFileRegistry(root, (protoFileName) =>
    //     imports?.find((f) => f.proto.name === protoFileName),
    //   )
    // biome-ignore lint/style/noNonNullAssertion: non-null assertion because we just created the registry from the file we look up
    //   return reg.getFile(root.name).getOrThrow()
    throw Exception('TODO')
}
