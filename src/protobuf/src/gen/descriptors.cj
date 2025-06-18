package protobuf.gen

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

    func value(): Int32 {
        match (this) {
            case DOUBLE => 1
            case FLOAT => 2
            case INT64 => 3
            case UINT64 => 4
            case INT32 => 5
            case FIXED64 => 6
            case FIXED32 => 7
            case BOOL => 8
            case STRING => 9
            case BYTES => 12
            case UINT32 => 13
            case SFIXED32 => 15
            case SFIXED64 => 16
            case SINT32 => 17
            case SINT64 => 18
        }
    }
}

public interface Desc <: ToString {
    prop kind: String
    prop typeName: String {
        get() {
            ''
        }
    }
    func toString(): String {
        '${kind} ${typeName}'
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
    public var enums: ArrayList<DescEnum> = ArrayList()
    public var messages: ArrayList<DescMessage> = ArrayList()
    public var extensions: ArrayList<DescExtension> = ArrayList()
    public var services: ArrayList<DescService> = ArrayList()
    public var deprecated: ?Bool = None
    public var proto: FileDescriptorProto = FileDescriptorProto.empty()

    public func toString(): String {
        'file ${proto.name}'
    }
}

public class DescEnum <: Desc {
    public prop kind: String {
        get() {
            "enum"
        }
    }
    var typeName_ = ''
    public prop typeName: String {
        get() {
            typeName_
        }
    }
    public var typeInfo: ?TypeInfo = None
    public var name: String = ''
    public var file: ?DescFile = None
    public var parent: ?DescMessage = None
    public var open_: Bool = true
    public var values: ArrayList<DescEnumValue> = ArrayList()
    public var value: HashMap<Int32, DescEnumValue> = HashMap()
    public var sharedPrefix: ?String = None
    public var deprecated: ?Bool = None
    public var proto: EnumDescriptorProto = EnumDescriptorProto.empty()

    public func toString(): String {
        'enum ${this.typeName}'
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
    public var parent: DescEnum = DescEnum()
    public var number: Int32 = -1
    public var deprecated: ?Bool = None
    public var proto: EnumValueDescriptorProto = EnumValueDescriptorProto.empty()

    public func toString(): String {
        'enum value ${parent.typeName}.${name}'
    }
}

public class DescMessage <: Desc {
    public prop kind: String {
        get() {
            "message"
        }
    }
    public var typeInfo: ?TypeInfo = None
    var typeName_: String = ''
    public prop typeName: String {
        get() {
            typeName_
        }
    }
    public var name: String = ''
    public var file: ?DescFile = None
    public var parent: ?DescMessage = None
    public var fields: ArrayList<DescField> = ArrayList()
    public var field: HashMap<String, DescField> = HashMap()
    public var oneofs: ArrayList<DescOneof> = ArrayList()
    public var members: ArrayList<Desc> = ArrayList() // (DescField | DescOneof)[]
    public var nestedEnums: ArrayList<DescEnum> = ArrayList()
    public var nestedMessages: ArrayList<DescMessage> = ArrayList()
    public var nestedExtensions: ArrayList<DescExtension> = ArrayList()
    public var deprecated: ?Bool = None
    public var proto: DescriptorProto = DescriptorProto.empty()

    public func toString(): String {
        'message ${this.typeName}'
    }
}

public class DescField <: Desc {
    public prop kind: String {
        get() {
            "field"
        }
    }
    public var parent: DescMessage = DescMessage()
    public var localName: String = ''

    public var name: String = ''
    public var number: Int32 = -1
    public var jsonName: String = ''
    public var deprecated: ?Bool = None
    // public var presence: SupportedFieldPresence
    public var proto: FieldDescriptorProto = FieldDescriptorProto.empty()

    /*descFieldSingularCommon*/
    public var oneof: ?DescOneof = None

    public var fieldKind: String = '' // "list"|"message"|"enum"|"map"

    /*descFieldScalar*/
    public var scalar: ?FieldDescriptorProto_Type = None
    public var longAsString: Bool = false
    public var message: ?DescMessage = None
    public var enum_: ?DescEnum = None
    public var getDefaultValue: ?() -> Any /*?ScalarValue<T>*/ = None

    /*descFieldList*/
    public var packed: ?Bool = None
    public var listKind: String = '' // "scalar"|"enum"|"message"
    public var delimitedEncoding: ?Bool = None

    /*descFieldMessage*/

    /*descFieldEnum*/

    /*descFieldMap*/
    public var mapKey: ?FieldDescriptorProto_Type = None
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
    public var parent: DescMessage = DescMessage()
    public var extendee: DescMessage = DescMessage()
    public var oneof: ?DescOneof = None

    public var name: String = ''
    public var number: Int = -1
    public var jsonName: String = ''
    public var deprecated: ?Bool = None
    // public var presence: SupportedFieldPresence
    public var proto: FieldDescriptorProto = FieldDescriptorProto.empty()
    public func toString(): String {
        'field ${parent.typeName}.${proto.name}'
    }

    public var fieldKind: String = '' // "list"|"message"|"enum"|"map"

    /*descFieldScalar*/
    public var scalar: ?ScalarType = None
    public var longAsString: ?Bool = None
    public var message: DescMessage = DescMessage()
    public var enum_: ?DescEnum = None
    public var getDefaultValue: ?() -> Any /*?ScalarValue<T>*/ = None

    /*descFieldList*/
    public var packed: ?Bool = None
    public var listKind: String = '' // "scalar"|"enum"|"message"
    public var delimitedEncoding: ?Bool = None
}

public class DescService <: Desc {
    public prop kind: String {
        get() {
            "service"
        }
    }
}
/**
 * Describes a oneof group in a protobuf source file.
 */
public class DescOneof <: Desc & Hashable & Equatable<DescOneof> {
    public prop kind: String {
        get() {
            "oneof"
        }
    }
    public prop name: String {
        get() {
            proto.name
        }
    }
    public var localName: String = ''
    public var parent: DescMessage = DescMessage()
    public var fields: ArrayList<DescField> = ArrayList()
    public var deprecated: Bool = false
    public var proto: OneofDescriptorProto = OneofDescriptorProto.empty()

    public func toString(): String {
        'oneof ${parent.typeName}.${this.name}'
    }
    public func hashCode(): Int {
        (name + localName).hashCode()
    }
    public operator func ==(that: DescOneof): Bool {
        this.toString() == that.toString()
    }
}
