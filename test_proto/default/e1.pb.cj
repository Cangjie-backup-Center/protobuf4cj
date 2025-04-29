package default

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

    protected func m_isEmpty(): Bool {
        p_name.isEmpty() && p_id == 0 && p_email.isEmpty()
    }

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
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

    public func unpack(src: BytesReader): Unit {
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

    public func pack(out: BytesWriter): Unit {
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

    public static func empty() { Person1() }
    public static func fromBytes(src: BytesReader) { let _x = Person1(); _x.unpack(src); _x }
}
