package ohos_app_cangjie_msg

import std.collection.*
import protobuf.*

public class Leaf <: MessageLite & TypedMessage<Leaf> {
    private var p_value1: ?Float64
    private var p_value2: ?Int32
    private var p_value3: ?Bool
    private var p_value4: ?String
    public let value5: RepeatedField<Float64>
    public let value6: RepeatedField<Int32>
    public let value7: RepeatedField<Bool>
    public let value8: RepeatedField<String>

    public init(
        value1!: ?Float64 = None,
        value2!: ?Int32 = None,
        value3!: ?Bool = None,
        value4!: ?String = None,
        value5!: Array<Float64> = [],
        value6!: Array<Int32> = [],
        value7!: Array<Bool> = [],
        value8!: Array<String> = []
    ) {
        this.p_value1 = value1
        this.p_value2 = value2
        this.p_value3 = value3
        this.p_value4 = value4
        this.value5 = RepeatedField<Float64>(value5)
        this.value6 = RepeatedField<Int32>(value6)
        this.value7 = RepeatedField<Bool>(value7)
        this.value8 = RepeatedField<String>(value8)
        m_init()
    }

    public init(src: Leaf__Builder) {
        this.p_value1 = src.value1
        this.p_value2 = src.value2
        this.p_value3 = src.value3
        this.p_value4 = src.value4
        this.value5 = RepeatedField<Float64>(src.value5)
        this.value6 = RepeatedField<Int32>(src.value6)
        this.value7 = RepeatedField<Bool>(src.value7)
        this.value8 = RepeatedField<String>(src.value8)
        m_init()
    }

    private func m_init() {
        m_init(value5)
        m_init(value6)
        m_init(value7)
        m_init(value8)
        m_innerInit()
    }

    public func clearValue1() { p_value1 = None; markDirty() }
    public prop hasValue1: Bool { get() { isPresent(p_value1) } }
    public mut prop value1: Float64 { get() { p_value1.getOrThrow() } set(_x) { p_value1 = _x; markDirty() } }

    public func clearValue2() { p_value2 = None; markDirty() }
    public prop hasValue2: Bool { get() { isPresent(p_value2) } }
    public mut prop value2: Int32 { get() { p_value2.getOrThrow() } set(_x) { p_value2 = _x; markDirty() } }

    public func clearValue3() { p_value3 = None; markDirty() }
    public prop hasValue3: Bool { get() { isPresent(p_value3) } }
    public mut prop value3: Bool { get() { p_value3.getOrThrow() } set(_x) { p_value3 = _x; markDirty() } }

    public func clearValue4() { p_value4 = None; markDirty() }
    public prop hasValue4: Bool { get() { isPresent(p_value4) } }
    public mut prop value4: String { get() { p_value4.getOrThrow() } set(_x) { p_value4 = _x; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (let Some(_v) <- p_value1) { _x += 1 + 8 }
        if (let Some(_v) <- p_value2) { _x += 1 + varintSize(_v) }
        if (let Some(_v) <- p_value3) { _x += 1 + 1 }
        if (let Some(_v) <- p_value4) { _x += 1 + binSize(_v) }
        if (!value5.isEmpty()) { _x += (1 + 8) * value5.size }
        if (!value6.isEmpty()) { for (_i in value6) { _x += 1 + varintSize(_i) } }
        if (!value7.isEmpty()) { _x += (1 + 1) * value7.size }
        if (!value8.isEmpty()) { for (_i in value8) { _x += 1 + binSize(_i) } }
        return _x
    }

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (let Some(_v) <- p_value1) { _x.write(_v) }
        if (let Some(_v) <- p_value2) { _x.write(_v) }
        if (let Some(_v) <- p_value3) { _x.write(_v) }
        if (let Some(_v) <- p_value4) { _x.write(_v.hashCode()) }
        if (!value5.isEmpty()) { _x.write(value5.hashCode()) }
        if (!value6.isEmpty()) { _x.write(value6.hashCode()) }
        if (!value7.isEmpty()) { _x.write(value7.hashCode()) }
        if (!value8.isEmpty()) { _x.write(value8.hashCode()) }
        return _x.finish()
    }

    protected func m_isEmpty(): Bool {
        isNone(p_value1) && isNone(p_value2) && isNone(p_value3) && isNone(p_value4) && value5.isEmpty() &&
        value6.isEmpty() && value7.isEmpty() && value8.isEmpty()
    }

    protected func m_clear(): Unit {
        p_value1 = None
        p_value2 = None
        p_value3 = None
        p_value4 = None
        value5.clear()
        value6.clear()
        value7.clear()
        value8.clear()
    }

    public operator func !=(src: Leaf): Bool { !(this == src) }
    public operator func ==(src: Leaf): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields &&
        p_value1 == src.p_value1 && p_value2 == src.p_value2 && p_value3 == src.p_value3 && p_value4 == src.p_value4 &&
        value5 == src.value5 && value6 == src.value6 && value7 == src.value7 && value8 == src.value8
    }

    public func mergeFrom(src: Leaf): Unit {
        if (let Some(_v) <- src.p_value1) { p_value1 = _v }
        if (let Some(_v) <- src.p_value2) { p_value2 = _v }
        if (let Some(_v) <- src.p_value3) { p_value3 = _v }
        if (let Some(_v) <- src.p_value4) { p_value4 = _v }
        if (!src.value5.isEmpty()) { value5.appendAll(src.value5) }
        if (!src.value6.isEmpty()) { value6.appendAll(src.value6) }
        if (!src.value7.isEmpty()) { value7.appendAll(src.value7) }
        if (!src.value8.isEmpty()) { value8.appendAll(src.value8) }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
    }

    public func copyFrom(src: Leaf): Leaf {
        p_value1 = src.p_value1
        p_value2 = src.p_value2
        p_value3 = src.p_value3
        p_value4 = src.p_value4
        value5.copyFrom(src.value5)
        value6.copyFrom(src.value6)
        value7.copyFrom(src.value7)
        value8.copyFrom(src.value8)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Leaf {
        return Leaf().copyFrom(this)
    }

    public func unpack<T>(src: T): Unit where T <: BytesReader {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_value1 = src.parseFloat64()
                case 2 => p_value2 = src.parseInt32()
                case 3 => p_value3 = src.parseBool()
                case 4 => p_value4 = src.parseString()
                case 5 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(value5, _s.parseFloat64()) } } else { s_add(value5, src.parseFloat64()) }
                case 6 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(value6, _s.parseInt32()) } } else { s_add(value6, src.parseInt32()) }
                case 7 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(value7, _s.parseBool()) } } else { s_add(value7, src.parseBool()) }
                case 8 => s_add(value8, src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func check(): Unit /* throws RequiredFieldNotSetException */ {
    }

    public func pack<T>(out: T): Unit where T <: BytesWriter {
        check()
        if (let Some(_v) <- p_value1) { out.append(9); out.packFixed(_v) }
        if (let Some(_v) <- p_value2) { out.append(16); out.packVarint(_v) }
        if (let Some(_v) <- p_value3) { out.append(24); out.packBool(_v) }
        if (let Some(_v) <- p_value4) { out.append(34); out.packBin(_v) }
        if (!value5.isEmpty()) { for (_i in value5) { out.append(41); out.packFixed(_i) } }
        if (!value6.isEmpty()) { for (_i in value6) { out.append(48); out.packVarint(_i) } }
        if (!value7.isEmpty()) { for (_i in value7) { out.append(56); out.packBool(_i) } }
        if (!value8.isEmpty()) { for (_i in value8) { out.append(66); out.packBin(_i) } }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (let Some(_v) <- p_value1) { _x.append("value1", _v) }
        if (let Some(_v) <- p_value2) { _x.append("value2", _v) }
        if (let Some(_v) <- p_value3) { _x.append("value3", _v) }
        if (let Some(_v) <- p_value4) { _x.append("value4", _v) }
        if (!value5.isEmpty()) { _x.append("value5", value5) }
        if (!value6.isEmpty()) { _x.append("value6", value6) }
        if (!value7.isEmpty()) { _x.append("value7", value7) }
        if (!value8.isEmpty()) { _x.append("value8", value8) }
        return _x.done().toString()
    }

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { Leaf() }
    public static func newBuilder() { Leaf__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = Leaf(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = Leaf(); _x.unpack(src); _x }
}

public class Leaf__Builder {
    public var value1: ?Float64 = None
    public func setValue1(value1: Float64) { this.value1 = value1; return this }

    public var value2: ?Int32 = None
    public func setValue2(value2: Int32) { this.value2 = value2; return this }

    public var value3: ?Bool = None
    public func setValue3(value3: Bool) { this.value3 = value3; return this }

    public var value4: ?String = None
    public func setValue4(value4: String) { this.value4 = value4; return this }

    public var value5: Array<Float64> = []
    public func setValue5(value5: Array<Float64>) { this.value5 = value5; return this }

    public var value6: Array<Int32> = []
    public func setValue6(value6: Array<Int32>) { this.value6 = value6; return this }

    public var value7: Array<Bool> = []
    public func setValue7(value7: Array<Bool>) { this.value7 = value7; return this }

    public var value8: Array<String> = []
    public func setValue8(value8: Array<String>) { this.value8 = value8; return this }

    public func build() { Leaf(this) }
}

public class Node <: MessageLite & TypedMessage<Node> {
    private var p_leaf: PbMessage<Leaf>
    public let children: RepeatedMessage<Node>

    public init(
        leaf!: ?Leaf = None,
        children!: Array<Node> = []
    ) {
        this.p_leaf = PbMessage<Leaf>(leaf)
        this.children = RepeatedMessage<Node>(children)
        m_init()
    }

    public init(src: Node__Builder) {
        this.p_leaf = PbMessage<Leaf>(src.leaf)
        this.children = RepeatedMessage<Node>(src.children)
        m_init()
    }

    private func m_init() {
        if (let Some(_v) <- p_leaf.data) { m_init(_v) }
        m_init(children)
        m_innerInit()
    }

    public func clearLeaf() { p_leaf.removeFrom(this); markDirty() }
    public prop hasLeaf: Bool { get() { isPresent(p_leaf.data) } }
    public mut prop leaf: Leaf { get() { p_leaf.data.getOrThrow() } set(_v) { p_leaf.set(this, _v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (let Some(_v) <- p_leaf.data) { _x += 1 + binSize(_v) }
        if (!children.isEmpty()) { for (_i in children) { _x += 1 + binSize(_i) } }
        return _x
    }

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (let Some(_v) <- p_leaf.data) { _x.write(_v.hashCode()) }
        if (!children.isEmpty()) { _x.write(children.hashCode()) }
        return _x.finish()
    }

    protected func m_isEmpty(): Bool {
        isNone(p_leaf.data) && children.isEmpty()
    }

    protected func m_clear(): Unit {
        p_leaf.removeFrom(this)
        children.clear()
    }

    public operator func !=(src: Node): Bool { !(this == src) }
    public operator func ==(src: Node): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields &&
        p_leaf.data == src.p_leaf.data && children == src.children
    }

    public func mergeFrom(src: Node): Unit {
        if (let Some(_v) <- src.p_leaf.data) { p_leaf.getOrDefault(this).mergeFrom(_v) }
        if (!src.children.isEmpty()) { children.appendAll(src.children) }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
    }

    public func copyFrom(src: Node): Node {
        p_leaf.copyFrom(this, src.p_leaf.data)
        children.copyFrom(src.children)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Node {
        return Node().copyFrom(this)
    }

    public func unpack<T>(src: T): Unit where T <: BytesReader {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_leaf.getOrDefault(this).unpack(subReader(src))
                case 2 => s_add(children, src)
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func check(): Unit /* throws RequiredFieldNotSetException */ {
    }

    public func pack<T>(out: T): Unit where T <: BytesWriter {
        check()
        if (let Some(_v) <- p_leaf.data) { out.append(10); out.packVarint(_v.size); _v.pack(out) }
        if (!children.isEmpty()) { for (_i in children) { out.append(18); out.packVarint(_i.size); _i.pack(out) } }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (let Some(_v) <- p_leaf.data) { _x.append("leaf", _v) }
        if (!children.isEmpty()) { _x.append("children", children) }
        return _x.done().toString()
    }

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { Node() }
    public static func newBuilder() { Node__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = Node(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = Node(); _x.unpack(src); _x }
}

public class Node__Builder {
    public var leaf: ?Leaf = None
    public func setLeaf(leaf: Leaf) { this.leaf = leaf; return this }

    public var children: Array<Node> = []
    public func setChildren(children: Array<Node>) { this.children = children; return this }

    public func build() { Node(this) }
}
