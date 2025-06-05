package p0

import std.collection.*
import protobuf.*

public class Person1 <: MessageLite & TypedMessage<Person1> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = ""
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        m_init()
    }

    public init(src: Person1__Builder) {
        this.p_name = src.name
        this.p_id = src.id
        this.p_email = src.email
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_name.isEmpty()) { _x += 1 + binSize(p_name) }
        if (p_id != 0) { _x += 1 + varintSize(p_id) }
        if (!p_email.isEmpty()) { _x += 1 + binSize(p_email) }
        return _x
    }

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (!p_name.isEmpty()) { _x.write(p_name.hashCode()) }
        if (p_id != 0) { _x.write(p_id) }
        if (!p_email.isEmpty()) { _x.write(p_email.hashCode()) }
        return _x.finish()
    }

    protected func m_isEmpty(): Bool {
        p_name.isEmpty() && p_id == 0 && p_email.isEmpty()
    }

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
    }

    public operator func !=(src: Person1): Bool { !(this == src) }
    public operator func ==(src: Person1): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields &&
        p_name == src.p_name && p_id == src.p_id && p_email == src.p_email
    }

    public func mergeFrom(src: Person1): Unit {
        if (!src.p_name.isEmpty()) { p_name = src.p_name }
        if (src.p_id != 0) { p_id = src.p_id }
        if (!src.p_email.isEmpty()) { p_email = src.p_email }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
    }

    public func copyFrom(src: Person1): Person1 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person1 {
        return Person1().copyFrom(this)
    }

    public func unpack<T>(src: T): Unit where T <: BytesReader {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_name = src.parseString()
                case 2 => p_id = src.parseInt32()
                case 3 => p_email = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack<T>(out: T): Unit where T <: BytesWriter {
        if (!p_name.isEmpty()) { out.append(10); out.packBin(p_name) }
        if (p_id != 0) { out.append(16); out.packVarint(p_id) }
        if (!p_email.isEmpty()) { out.append(26); out.packBin(p_email) }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (!p_name.isEmpty()) { _x.append("name", p_name) }
        if (p_id != 0) { _x.append("id", p_id) }
        if (!p_email.isEmpty()) { _x.append("email", p_email) }
        return _x.done().toString()
    }

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { Person1() }
    public static func newBuilder() { Person1__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = Person1(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = Person1(); _x.unpack(src); _x }
}

public class Person1__Builder {
    public var name: String = ""
    public func setName(name: String) { this.name = name; return this }

    public var id: Int32 = Int32(0)
    public func setId(id: Int32) { this.id = id; return this }

    public var email: String = ""
    public func setEmail(email: String) { this.email = email; return this }

    public func build() { Person1(this) }
}
