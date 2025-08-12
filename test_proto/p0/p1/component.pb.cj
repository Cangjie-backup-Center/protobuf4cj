package p0.p1

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
//import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class CPU <: MessageLite & TypedMessage<CPU> & JsonSerializable & JsonDeserializable<CPU> {
    var name: String
    var frequency: Int64

    public init(
        name!: String = "",
        frequency!: Int64 = 0
    ) {
        this.name = name
        this.frequency = frequency
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!name.isEmpty()) { _x += 1 + binSize(name) }
        if (frequency != 0) { _x += 1 + varintSize(frequency) }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => name = src.parseString()
                case 2 => frequency = src.parseInt64()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!name.isEmpty()) { outappend(10); out.packBin(name) }
        if (frequency != 0) { outappend(16); out.packVarint(frequency) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):CPU { let _x = CPU(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): CPU {
        var res = CPU()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'name'=>res.name = r.readValue<String>()
                            case 'frequency'=>res.frequency=Int64.parse(r.readValue<String>())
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
        if (!name.isEmpty()) { w.writeName('name').writeValue(name) }
        if (frequency != 0) { w.writeName('frequency').writeValue(frequency.toString()) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackCPU(bytes: Array<Byte>): String {
    return Bytes2Message2Json<CPU>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packCPU(json: String): Array<Byte> {
    return Json2Message2Bytes<CPU>(json)
}
