package protobuf.gen

/**
 * Parse an enum value from the Protobuf text format.
 *
 * @private
 */
public func parseTextFormatEnumValue(
    descEnum: DescEnum,
    value: String
): Int32 {
    let enumValue = (descEnum.values |> filter {v => v.name == value} |> first) ?? throw Exception(
        'cannot parse ${descEnum} default value: ${value}')
    return enumValue.number
}

/**
 * Parse a scalar value from the Protobuf text format.
 *
 * @private
 */
public func parseTextFormatScalarValue(
    type_: FieldDescriptorProto_Type,
    value: String
): Any /* number | Bool | String | bigint | Uint8Array */ {
    match (type_) {
        case TYPE_STRING => return value
        case TYPE_INT64 | TYPE_SFIXED64 | TYPE_SINT64 => return Int64.parse(value)
        case TYPE_UINT64 | TYPE_FIXED64 => return UInt64.parse(value)
        case TYPE_DOUBLE | TYPE_FLOAT => Float64.parse(value)
        case TYPE_BOOL => value == "true"
        case TYPE_INT32 | TYPE_SINT32 | TYPE_FIXED32 | TYPE_SFIXED32 => Int32.parse(value)
        case TYPE_UINT32 => UInt32.parse(value)
        case _ => throw Exception()
    }
}
