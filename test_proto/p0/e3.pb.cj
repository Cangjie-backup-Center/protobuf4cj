package p0

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
////import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Example3_e31 <: MessageLite & TypedMessage<Example3_e31> & JsonSerializable & JsonDeserializable<Example3_e31> {
    private var p_url: String

    public init(
        url!: String = ""
    ) {
        this.p_url = url
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_innerInit()
    }

    public mut prop url: String { get() { p_url } set(_v) { p_url = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_url.isEmpty()) { _x += 1 + binSize(p_url) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_url.isEmpty()
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_url = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_url.isEmpty()) { outappend(10); out.packBin(p_url) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example3_e31 { let _x = Example3_e31(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Example3_e31 {
        var res = Example3_e31()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'url'=>res.p_url = r.readValue<String>()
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
        w.writeName('url').writeValue(url)
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample3_e31(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example3_e31>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample3_e31(json: String): Array<Byte> {
    return Json2Message2Bytes<Example3_e31>(json)
}

//@InteropV2[ArkTS]
public class Example3 <: MessageLite & TypedMessage<Example3> & JsonSerializable & JsonDeserializable<Example3> {
    private var p_field1: BytesSlice
    public let field4: MapMessage<UInt64, Example3_e31>
    public let field5: MapMessage<String, Example3_e31>
    private var p_field6: Int64
    private var p_field7: UInt64

    public init(
        field1!: BytesSlice = BytesSlice(),
        field4!: MapField<UInt64, Example3_e31> = MapField(),
        field5!: MapField<String, Example3_e31> = MapField(),
        field6!: Int64 = 0,
        field7!: UInt64 = UInt64(0)
    ) {
        this.p_field1 = field1
        this.field4 = MapMessage<UInt64, Example3_e31>(field4)
        this.field5 = MapMessage<String, Example3_e31>(field5)
        this.p_field6 = field6
        this.p_field7 = field7
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_init(field4)
        m_init(field5)
        m_innerInit()
    }

    public mut prop field1: BytesSlice { get() { p_field1 } set(_v) { p_field1 = _v; markDirty() } }

    public mut prop field6: Int64 { get() { p_field6 } set(_v) { p_field6 = _v; markDirty() } }

    public mut prop field7: UInt64 { get() { p_field7 } set(_v) { p_field7 = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_field1.isEmpty()) { _x += 1 + binSize(p_field1) }
        if (!field4.isEmpty()) { for ((_k, _v) in field4) { var _s = 0; if (_k != 0) { _s += 1 + varintSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; _x += 1 + varintSize(_s) + _s } }
        if (!field5.isEmpty()) { for ((_k, _v) in field5) { var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; _x += 1 + varintSize(_s) + _s } }
        if (p_field6 != 0) { _x += 1 + varintSize(p_field6) }
        if (p_field7 != 0) { _x += 1 + varintSize(p_field7) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_field1.isEmpty() && field4.isEmpty() && field5.isEmpty() && p_field6 == 0 && p_field7 == 0
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_field1 = src.parseBytesSlice()
                case 3 => let _s = subReader(src); var _k = UInt64(0); var _v = Example3_e31(); while (!_s.isEmpty()) { match (_s.parseTag()[0]) { case 1 => _k = _s.parseUInt64() case 2 => _v.unpack(subReader(_s)) case _ => throw ParseValueExecption("map") } }; s_add(field4, _k, _v)
                case 4 => let _s = subReader(src); var _k = ""; var _v = Example3_e31(); while (!_s.isEmpty()) { match (_s.parseTag()[0]) { case 1 => _k = _s.parseString() case 2 => _v.unpack(subReader(_s)) case _ => throw ParseValueExecption("map") } }; s_add(field5, _k, _v)
                case 6 => p_field6 = src.parseInt64()
                case 7 => p_field7 = src.parseUInt64()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_field1.isEmpty()) { outappend(10); out.packBin(p_field1) }
        if (!field4.isEmpty()) { for ((_k, _v) in field4) { outappend(26); var _s = 0; if (_k != 0) { _s += 1 + varintSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; out.packVarint(_s); if (_k != 0) { outappend(8); out.packVarint(_k) }; if (!_v.isEmpty()) { outappend(18); out.packVarint(_v.size); _v.pack(out) } } }
        if (!field5.isEmpty()) { for ((_k, _v) in field5) { outappend(34); var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; out.packVarint(_s); if (!_k.isEmpty()) { outappend(10); out.packBin(_k) }; if (!_v.isEmpty()) { outappend(18); out.packVarint(_v.size); _v.pack(out) } } }
        if (p_field6 != 0) { outappend(48); out.packVarint(p_field6) }
        if (p_field7 != 0) { outappend(56); out.packVarint(p_field7) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example3 { let _x = Example3(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Example3 {
        var res = Example3()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'field1'=>res.field1=RoArray(r.readValue<Array<UInt8>>())
                            case 'field4'=>res.field4.putAll(r.readValue<MapMessage<UInt64, Example3_e31>>())
                            case 'field5'=>res.field5.putAll(r.readValue<HashMap<String, Example3_e31>>())
                            case 'field6'=>res.field6=Int64.parse(r.readValue<String>())
                            case 'field7'=>res.field7=UInt64.parse(r.readValue<String>())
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
        w.writeName('field4').writeValue(field4)
        w.writeName('field5').writeValue(field5.getRawData())
        w.writeName('field6').writeValue(field6.toString())
        w.writeName('field7').writeValue(field7.toString())
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample3(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example3>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample3(json: String): Array<Byte> {
    return Json2Message2Bytes<Example3>(json)
}
