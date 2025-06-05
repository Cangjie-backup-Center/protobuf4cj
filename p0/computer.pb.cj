package p0

import std.collection.*
import protobuf.*
import p0.p1 as pkg_p0_p1
import p0.p1.*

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

    public init(src: Computer__Builder) {
        this.p_name = src.name
        this.p_cpu = PbMessage(src.cpu)
        m_init()
    }

    private func m_init() {
        if (let Some(_v) <- p_cpu.data) { m_init(_v) }
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop cpu: pkg_p0_p1.CPU { get() { p_cpu.getOrDefault(this) } set(_v) { p_cpu.set(this, _v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_name.isEmpty()) { _x += 1 + binSize(p_name) }
        if (let Some(_v) <- p_cpu.nonEmptyData()) { _x += 1 + binSize(_v) }
        return _x
    }

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (!p_name.isEmpty()) { _x.write(p_name.hashCode()) }
        if (let Some(_v) <- p_cpu.nonEmptyData()) { _x.write(_v.hashCode()) }
        return _x.finish()
    }

    protected func m_isEmpty(): Bool {
        p_name.isEmpty() && p_cpu.isEmpty()
    }

    protected func m_clear(): Unit {
        p_name = ""
        p_cpu.removeFrom(this)
    }

    public operator func !=(src: Computer): Bool { !(this == src) }
    public operator func ==(src: Computer): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields &&
        p_name == src.p_name && p_cpu.data == src.p_cpu.data
    }

    public func mergeFrom(src: Computer): Unit {
        if (!src.p_name.isEmpty()) { p_name = src.p_name }
        if (let Some(_v) <- src.p_cpu.data) { p_cpu.getOrDefault(this).mergeFrom(_v) }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
    }

    public func copyFrom(src: Computer): Computer {
        p_name = src.p_name
        p_cpu.copyFrom(this, src.p_cpu.data)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Computer {
        return Computer().copyFrom(this)
    }

    public func unpack<T>(src: T): Unit where T <: BytesReader {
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

    public func pack<T>(out: T): Unit where T <: BytesWriter {
        if (!p_name.isEmpty()) { out.append(10); out.packBin(p_name) }
        if (let Some(_v) <- p_cpu.nonEmptyData()) { out.append(18); out.packVarint(_v.size); _v.pack(out) }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (!p_name.isEmpty()) { _x.append("name", p_name) }
        if (let Some(_v) <- p_cpu.nonEmptyData()) { _x.append("cpu", _v) }
        return _x.done().toString()
    }

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { Computer() }
    public static func newBuilder() { Computer__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = Computer(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = Computer(); _x.unpack(src); _x }
}

public class Computer__Builder {
    public var name: String = ""
    public func setName(name: String) { this.name = name; return this }

    public var cpu: ?pkg_p0_p1.CPU = None
    public func setCpu(cpu: pkg_p0_p1.CPU) { this.cpu = cpu; return this }

    public func build() { Computer(this) }
}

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

    public init(src: CPU__Builder) {
        this.p_name = src.name
        this.p_frequency = src.frequency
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

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (!p_name.isEmpty()) { _x.write(p_name.hashCode()) }
        if (p_frequency != 0) { _x.write(p_frequency) }
        return _x.finish()
    }

    protected func m_isEmpty(): Bool {
        p_name.isEmpty() && p_frequency == 0
    }

    protected func m_clear(): Unit {
        p_name = ""
        p_frequency = 0
    }

    public operator func !=(src: CPU): Bool { !(this == src) }
    public operator func ==(src: CPU): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields &&
        p_name == src.p_name && p_frequency == src.p_frequency
    }

    public func mergeFrom(src: CPU): Unit {
        if (!src.p_name.isEmpty()) { p_name = src.p_name }
        if (src.p_frequency != 0) { p_frequency = src.p_frequency }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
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

    public func unpack<T>(src: T): Unit where T <: BytesReader {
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

    public func pack<T>(out: T): Unit where T <: BytesWriter {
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

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { CPU() }
    public static func newBuilder() { CPU__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = CPU(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = CPU(); _x.unpack(src); _x }
}

public class CPU__Builder {
    public var name: String = ""
    public func setName(name: String) { this.name = name; return this }

    public var frequency: Int64 = 0
    public func setFrequency(frequency: Int64) { this.frequency = frequency; return this }

    public func build() { CPU(this) }
}

public enum PhoneType <: Enum<PhoneType> {
    MOBILE | FIXED

    public func value(): Int32 {
        match(this) {
            case MOBILE => 0
            case FIXED => 1
        }
    }

    public func toString(): String {
        match(this) {
            case MOBILE => "MOBILE"
            case FIXED => "FIXED"
        }
    }

    public operator func==(value: PhoneType) {
        match((this, value)) {
            case (MOBILE, MOBILE) => true
            case (FIXED, FIXED) => true
            case _ => false
        }
    }

    public func isEmpty() { match (this) { case MOBILE => true case _ => false } }

    public static func empty(): PhoneType { MOBILE }

    public static func parse(value: Int32): PhoneType {
        match(value) {
            case 0 => MOBILE
            case 1 => FIXED
            case _ => throw InvalidEnumValueException("PhoneType", value)
        }
    }

    public static func parse(value: String): PhoneType {
        match(value) {
            case "MOBILE" => MOBILE
            case "FIXED" => FIXED
            case _ => throw UnmatchedEnumStringException("PhoneType", value)
        }
    }
}
