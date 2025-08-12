package default

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
//import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Person1 <: MessageLite & TypedMessage<Person1> & JsonSerializable & JsonDeserializable<Person1> {
    var name: String
    var id: Int32
    var email: String

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = ""
    ) {
        this.name = name
        this.id = id
        this.email = email
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!name.isEmpty()) { _x += 1 + binSize(name) }
        if (id != 0) { _x += 1 + varintSize(id) }
        if (!email.isEmpty()) { _x += 1 + binSize(email) }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => name = src.parseString()
                case 2 => id = src.parseInt32()
                case 3 => email = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!name.isEmpty()) { outappend(10); out.packBin(name) }
        if (id != 0) { outappend(16); out.packVarint(id) }
        if (!email.isEmpty()) { outappend(26); out.packBin(email) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Person1 { let _x = Person1(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person1 {
        var res = Person1()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'name'=>res.name = r.readValue<String>()
                            case 'id'=>res.id = r.readValue<Int32>()
                            case 'email'=>res.email = r.readValue<String>()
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
        if (id != 0) { w.writeName('id').writeValue(id) }
        if (!email.isEmpty()) { w.writeName('email').writeValue(email) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackPerson1(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person1>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson1(json: String): Array<Byte> {
    return Json2Message2Bytes<Person1>(json)
}
