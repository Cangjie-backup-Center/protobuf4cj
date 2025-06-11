package gen

/**
 * Scalar value types. This is a subset of field types declared by protobuf
 * enum google.protobuf.FieldDescriptorProto.Type The types GROUP and MESSAGE
 * are omitted, but the numerical values are identical.
 */
public enum ScalarType {
    // 0 is reserved for errors.
    // Order is weird for historical reasons.
    | DOUBLE //= 1,
    | FLOAT //= 2,
    // Not ZigZag encoded.  Negative numbers take 10 bytes.  Use TYPE_SINT64 if
    // negative values are likely.
    | INT64 //= 3,
    | UINT64 //= 4,
    // Not ZigZag encoded.  Negative numbers take 10 bytes.  Use TYPE_SINT32 if
    // negative values are likely.
    | INT32 //= 5,
    | FIXED64 //= 6,
    | FIXED32 //= 7,
    | BOOL //= 8,
    | STRING //= 9,
    // Tag-delimited aggregate.
    // Group type is deprecated and not supported in proto3. However, Proto3
    // implementations should still be able to parse the group wire format and
    // treat group fields as unknown fields.
    // TYPE_GROUP = 10,
    // TYPE_MESSAGE = 11,  // Length-delimited aggregate.

    // New in version 2.
    | BYTES //= 12,
    | UINT32 //= 13,
    // TYPE_ENUM = 14,
    | SFIXED32 //= 15,
    | SFIXED64 //= 16,
    | SINT32 //= 17, // Uses ZigZag encoding.
    | SINT64 //= 18, // Uses ZigZag encoding.
}

public interface Desc {
    prop kind: String
    prop typeName: String {
        get() {
            '\0'
        }
    }
}

public class DescFile <: Desc {
    public prop kind: String {
        get() {
            "file"
        }
    }
    // let edition: SupportedEdition
    public var name: String = ''
    public var dependencies: Array<DescFile> = []
    public var enums: Array<DescEnum> = []
    public var messages: Array<DescMessage> = []
    public var extensions: Array<DescExtension> = []
    public var services: Array<DescService> = []
    public var deprecated: ?Bool = None
    public var proto: FileDescriptorProto = FileDescriptorProto.empty()

    public func toString(): String {
        ''
    }
}

public class DescEnum <: Desc {
    public prop kind: String {
        get() {
            "enum"
        }
    }
    public prop typeName: String {
        get() {
            throw Exception('TODO')
        }
    }
    public var name: String = ''
    public var file: ?DescFile = None
    public var parent: ?DescMessage = None
    public var canopen: ?Bool = None
    public var values: ?Array<DescEnumValue> = None
    public var value: ?HashMap<Int, DescEnumValue> = None
    public var sharedPrefix: ?String = None
    public var deprecated: ?Bool = None
    public var proto: EnumDescriptorProto = EnumDescriptorProto.empty()

    public func toString(): String {
        ''
    }
}

public class DescEnumValue <: Desc {
    public prop kind: String {
        get() {
            "enum_value"
        }
    }
    public var name: String = ''
    public var localName: String = ''
    public var parent: ?DescEnum = None
    public var number: ?Int = None
    public var deprecated: ?Bool = None
    public var proto: EnumValueDescriptorProto = EnumValueDescriptorProto.empty()

    public func toString(): String {
        ''
    }
}

public class DescMessage <: Desc {
    public prop kind: String {
        get() {
            "message"
        }
    }
    public var typeInfo: ?TypeInfo = None
    public prop typeName: String {
        get() {
            throw Exception('TODO')
        }
    }
    public var name: String = ''
    public var file: ?DescFile = None
    public var parent: ?DescMessage = None
    public var fields: ?Array<DescField> = None
    public var field: ?HashMap<String, DescField> = None
    public var oneofs: ?Array<DescOneof> = None
    public var members: ?Array<Desc> = None // (DescField | DescOneof)[]
    public var nestedEnums: Array<DescEnum> = []
    public var nestedMessages: Array<DescMessage> = []
    public var nestedExtensions: Array<DescExtension> = []
    public var deprecated: ?Bool = None
    public var proto: DescriptorProto = DescriptorProto.empty()

    public func toString(): String {
        ''
    }
}

public class DescField {
    public prop kind: String {
        get() {
            "field"
        }
    }
    public var parent: DescMessage = DescMessage()
    public var localName: String = ''

    public var name: String = ''
    public var number: ?Int = None
    public var jsonName: String = ''
    public var deprecated: ?Bool = None
    // public var presence: SupportedFieldPresence
    public var proto: FieldDescriptorProto = FieldDescriptorProto.empty()

    /*descFieldSingularCommon*/
    public var oneof: ?DescOneof = None

    public var fieldKind: String = '' // "list"|"message"|"enum"|"map"

    /*descFieldScalar*/
    public var scalar: ?ScalarType = None
    public var longAsString: ?Bool = None
    public var message: ?DescMessage = None
    public var descEnum: ?DescEnum = None
    public func getDefaultValue(): Any /*?ScalarValue<T>*/ {
        throw Exception('todo')
    }

    /*descFieldList*/
    public var packed: ?Bool = None
    public var listKind: String = '' // "scalar"|"enum"|"message"
    public var delimitedEncoding: ?Bool = None

    /*descFieldMessage*/

    /*descFieldEnum*/

    /*descFieldMap*/
    public var mapKey: ?ScalarType = None
    // public var delimitedEncoding: false
    public var mapKind: String = '' // "scalar"|"enum"|"message"
}

public class DescExtension <: Desc {
    public prop kind: String {
        get() {
            "extension"
        }
    }
    public prop typeName: String {
        get() {
            throw Exception('TODO')
        }
    }
    public var file: ?DescFile = None
    public var parent: ?DescMessage = None
    public var extendee: DescMessage = DescMessage()
    public var oneof: ?DescOneof = None

    public var name: String = ''
    public var number: Int = -1
    public var jsonName: String = ''
    public var deprecated: ?Bool = None
    // public var presence: SupportedFieldPresence
    public var proto: FieldDescriptorProto = FieldDescriptorProto.empty()
    public func toString(): String {
        ''
    }

    public var fieldKind: String = '' // "list"|"message"|"enum"|"map"

    /*descFieldScalar*/
    public var scalar: ?ScalarType = None
    public var longAsString: ?Bool = None
    public var message: DescMessage = DescMessage()
    public var descEnum: ?DescEnum = None
    public func getDefaultValue(): Any /*?ScalarValue<T>*/ {
        throw Exception('todo')
    }

    /*descFieldList*/
    public var packed: ?Bool = None
    public var listKind: String = '' // "scalar"|"enum"|"message"
    public var delimitedEncoding: ?Bool = None
}

public class DescOneof <: Desc {
    public prop kind: String {
        get() {
            "oneof"
        }
    }
}

public class DescService <: Desc {
    public prop kind: String {
        get() {
            "service"
        }
    }
}
