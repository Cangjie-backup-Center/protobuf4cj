package p0.p1

import std.collection.*
import protobuf.*

public class CPU <: MessageLite & TypedMessage<CPU> {
    private var p_name: String
    private var p_frequency: Int64

    public init(
        name!: String = "",
        frequency!: Int64 = 0
    ) {
        this.p_name = name
        this.p_frequency = frequency
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop frequency: Int64 { get() { p_frequency } set(_v) { p_frequency = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_name.isEmpty()) { _x += 1 + binSize(p_name) }
        if (p_frequency != 0) { _x += 1 + varintSize(p_frequency) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_name.isEmpty() && p_frequency == 0
    }

    protected func m_clear(): Unit {
        p_name = ""
        p_frequency = 0
    }

    public func copyFrom(src: CPU): CPU {
        p_name = src.p_name
        p_frequency = src.p_frequency
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): CPU {
        return CPU().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_name = src.parseString()
                case 2 => p_frequency = src.parseInt64()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        if (!p_name.isEmpty()) { out.append(10); out.packBin(p_name) }
        if (p_frequency != 0) { out.append(16); out.packVarint(p_frequency) }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (!p_name.isEmpty()) { _x.append("name", p_name) }
        if (p_frequency != 0) { _x.append("frequency", p_frequency) }
        return _x.done().toString()
    }

    public static func empty() { CPU() }
    public static func fromBytes(src: BytesReader) { let _x = CPU(); _x.unpack(src); _x }
}
