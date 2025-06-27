package protobuf.gen

public func fromBinary<T>(
    schema: DescMessage,
    bytes: Array<Byte>
): T {
    //   let msg = reflect(schema, undefined, false)
    //   readMessage(
    //     msg,
    //     new BinaryReader(bytes),
    //     makeReadOptions(options),
    //     false,
    //     bytes.byteLength,
    //   )
    //   return msg.message as MessageShape<T>
    throw Exception('TODO')
}
public func toBinary<T>(
    schema: DescMessage,
    obj: T
): Array<Byte> {
    //   let msg = reflect(schema, undefined, false)
    //   readMessage(
    //     msg,
    //     new BinaryReader(bytes),
    //     makeReadOptions(options),
    //     false,
    //     bytes.byteLength,
    //   )
    //   return msg.message as MessageShape<T>
    throw Exception('TODO')
}

public interface BinaryReadOptions {
    /**
     * Retain unknown fields during parsing? The default behavior is to retain
     * unknown fields and include them in the serialized output.
     *
     * For more details see https://developers.google.com/protocol-buffers/docs/proto3#unknowns
     */
    prop readUnknownFields: ?Bool
}
