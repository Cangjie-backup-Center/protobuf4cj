package p0

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
////import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

private type Example2_Enum1 = Int32
//@InteropV2[ArkTS] //enum value
private const Example2_Enum1__UNKNOWN_E1: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const Example2_Enum1__E1_KIND1: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const Example2_Enum1__E1_KIND2: Int32 = 2

private type Example2_Enum2 = Int32
//@InteropV2[ArkTS] //enum value
private const Example2_Enum2__UNKNOWN_E2: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const Example2_Enum2__E2_KIND1: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const Example2_Enum2__E2_KIND2: Int32 = 2

//@InteropV2[ArkTS]
public class Example2 <: MessageLite & TypedMessage<Example2> & JsonSerializable & JsonDeserializable<Example2> {
    private var p_field1: String
    private var p_field2: Int32/*Example2_Enum1*/
    private var p_field3: UInt64
    public let field4: MapField<UInt64, Int32/*Example2_Enum2*/>

    public init(
        field1!: String = "",
        field2!: Int32/*Example2_Enum1*/ = -1i32,
        field3!: UInt64 = UInt64(0),
        field4!: MapField<UInt64, Int32/*Example2_Enum2*/> = MapField()
    ) {
        this.p_field1 = field1
        this.p_field2 = field2
        this.p_field3 = field3
        this.field4 = MapField<UInt64, Int32/*Example2_Enum2*/>(field4)
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_init(field4)
        m_innerInit()
    }

    public mut prop field1: String { get() { p_field1 } set(_v) { p_field1 = _v; markDirty() } }

    public mut prop field2: Int32/*Example2_Enum1*/ { get() { p_field2 } set(_v) { p_field2 = _v; markDirty() } }

    public mut prop field3: UInt64 { get() { p_field3 } set(_v) { p_field3 = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_field1.isEmpty()) { _x += 1 + binSize(p_field1) }
        if (p_field2!=-1) { _x += 1 + sintSize(p_field2) }
        if (p_field3 != 0) { _x += 1 + varintSize(p_field3) }
        if (!field4.isEmpty()) { for ((_k, _v) in field4) { var _s = 0; if (_k != 0) { _s += 1 + varintSize(_k) }; if (_v!=-1) { _s += 1 + sintSize(_v) }; _x += 1 + varintSize(_s) + _s } }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_field1.isEmpty() && field2 == -1 && p_field3 == 0 && field4.isEmpty()
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_field1 = src.parseString()
                case 2 => p_field2 = (src.parseInt32())
                case 3 => p_field3 = src.parseUInt64()
                case 4 => let _s = subReader(src); var _k = UInt64(0); var _v = -1i32; while (!_s.isEmpty()) { match (_s.parseTag()[0]) { case 1 => _k = _s.parseUInt64() case 2 => _v = (_s.parseInt32()) case _ => throw ParseValueExecption("map") } }; s_add(field4, _k, _v)
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_field1.isEmpty()) { outappend(10); out.packBin(p_field1) }
        if (p_field2!=-1) { outappend(16); out.packVarint(p_field2) }
        if (p_field3 != 0) { outappend(24); out.packVarint(p_field3) }
        if (!field4.isEmpty()) { for ((_k, _v) in field4) { outappend(34); var _s = 0; if (_k != 0) { _s += 1 + varintSize(_k) }; if (_v!=-1) { _s += 1 + sintSize(_v) }; out.packVarint(_s); if (_k != 0) { outappend(8); out.packVarint(_k) }; if (_v!=-1) { outappend(16); out.packVarint(_v) } } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example2 { let _x = Example2(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Example2 {
        var res = Example2()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'field1'=>res.p_field1 = r.readValue<String>()
                            case 'field2'=>res.p_field2 = r.readValue<Int32/*Example2_Enum1*/>()
                            case 'field3'=>res.field3=UInt64.parse(r.readValue<String>())
                            case 'field4'=>res.field4.putAll(r.readValue<MapField<UInt64, Int32/*Example2_Enum2*/>>())
                            case _ => ()
                        }
                    }
                    r.endObject()
                    break
                case _ => throw Exception()
            }
        }
        return res
    }
    public func toJson(w: JsonWriter): Unit {
        w.startObject()
        w.writeName('field1').writeValue(field1)
        w.writeName('field2').writeValue(field2)
        w.writeName('field3').writeValue(field3.toString())
        w.writeName('field4').writeValue(field4)
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample2(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example2>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample2(json: String): Array<Byte> {
    return Json2Message2Bytes<Example2>(json)
}
