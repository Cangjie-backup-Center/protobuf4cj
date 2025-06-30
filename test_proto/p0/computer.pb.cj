package p0

import std.collection.*
import protobuf.*
import p0.p1 as pkg_p0_p1
import p0.p1.*

//@InteropV2[ArkTS]
public class Computer <: MessageLite & TypedMessage<Computer> {
    private var p_name: String
    private var p_cpu: PbMessage<pkg_p0_p1.CPU>

    public init(
        name!: String = "",
        cpu!: ?pkg_p0_p1.CPU = None
    ) {
        this.p_name = name
        this.p_cpu = PbMessage<pkg_p0_p1.CPU>(cpu)
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        if (let Some(_v) <- p_cpu.data) { m_init(_v) }
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop cpu: pkg_p0_p1.CPU { get() { p_cpu.getOrDefault(this) } set(_v) { p_cpu.set(this, _v); markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_name.isEmpty()) { _x += 1 + binSize(p_name) }
        if (let Some(_v) <- p_cpu.nonEmptyData()) { _x += 1 + binSize(_v) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_name = src.parseString()
                case 2 => p_cpu.getOrDefault(this).unpack(subReader(src))
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_name.isEmpty()) { outappend(10); out.packBin(p_name) }
        if (let Some(_v) <- p_cpu.nonEmptyData()) { outappend(18); out.packVarint(_v.size); _v.pack(out) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Computer { let _x = Computer(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Computer { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop frequency: Int64 { get() { p_frequency } set(_v) { p_frequency = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_name.isEmpty()) { _x += 1 + binSize(p_name) }
        if (p_frequency != 0) { _x += 1 + varintSize(p_frequency) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_name.isEmpty()) { outappend(10); out.packBin(p_name) }
        if (p_frequency != 0) { outappend(16); out.packVarint(p_frequency) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):CPU { let _x = CPU(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):CPU { fromBytes(SimpleReader(src)) }
}

public type PhoneType = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType__MOBILE: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType__FIXED: Int32 = 1
