package default

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
////import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Person1 <: MessageLite & TypedMessage<Person1> & JsonSerializable & JsonDeserializable<Person1> {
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

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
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

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_name.isEmpty()) { outappend(10); out.packBin(p_name) }
        if (p_id != 0) { outappend(16); out.packVarint(p_id) }
        if (!p_email.isEmpty()) { outappend(26); out.packBin(p_email) }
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
                            case 'name'=>res.p_name = r.readValue<String>()
                            case 'id'=>res.p_id = r.readValue<Int32>()
                            case 'email'=>res.p_email = r.readValue<String>()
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
        w.writeName('name').writeValue(name)
        w.writeName('id').writeValue(id)
        w.writeName('email').writeValue(email)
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
