package p0.big

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
////import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Person0000 <: MessageLite & TypedMessage<Person0000> & JsonSerializable & JsonDeserializable<Person0000> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone0000>
    public let socialAccounts: RepeatedMessage<SocialAccount0000>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone0000> = [],
        socialAccounts!: Array<SocialAccount0000> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone0000>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount0000>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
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
        if (!phones.isEmpty()) { for (_i in phones) { _x += 1 + binSize(_i) } }
        if (!socialAccounts.isEmpty()) { for (_i in socialAccounts) { _x += 1 + binSize(_i) } }
        if (!associates.isEmpty()) { for ((_k, _v) in associates) { var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; _x += 1 + varintSize(_s) + _s } }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_name.isEmpty() && p_id == 0 && p_email.isEmpty() && phones.isEmpty() && socialAccounts.isEmpty() &&
        associates.isEmpty()
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_name = src.parseString()
                case 2 => p_id = src.parseInt32()
                case 3 => p_email = src.parseString()
                case 4 => s_add(phones, src)
                case 5 => s_add(socialAccounts, src)
                case 6 => let _s = subReader(src); var _k = ""; var _v = ""; while (!_s.isEmpty()) { match (_s.parseTag()[0]) { case 1 => _k = _s.parseString() case 2 => _v = _s.parseString() case _ => throw ParseValueExecption("map") } }; s_add(associates, _k, _v)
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
        if (!phones.isEmpty()) { for (_i in phones) { outappend(34); out.packVarint(_i.size); _i.pack(out) } }
        if (!socialAccounts.isEmpty()) { for (_i in socialAccounts) { outappend(42); out.packVarint(_i.size); _i.pack(out) } }
        if (!associates.isEmpty()) { for ((_k, _v) in associates) { outappend(50); var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; out.packVarint(_s); if (!_k.isEmpty()) { outappend(10); out.packBin(_k) }; if (!_v.isEmpty()) { outappend(18); out.packBin(_v) } } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Person0000 { let _x = Person0000(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person0000 {
        var res = Person0000()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone0000>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount0000>>())
                            case 'associates'=>res.associates.putAll(r.readValue<HashMap<String, String>>())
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
        w.writeName('phones').writeValue(phones.getRawData())
        w.writeName('socialAccounts').writeValue(socialAccounts.getRawData())
        w.writeName('associates').writeValue(associates.getRawData())
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackPerson0000(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person0000>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson0000(json: String): Array<Byte> {
    return Json2Message2Bytes<Person0000>(json)
}

//@InteropV2[ArkTS]
public class Phone0000 <: MessageLite & TypedMessage<Phone0000> & JsonSerializable & JsonDeserializable<Phone0000> {
    private var p_phoneType: Int32/*PhoneType0000*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType0000*/ = -1i32,
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_innerInit()
    }

    public mut prop phoneType: Int32/*PhoneType0000*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (p_phoneType!=-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        phoneType == -1 && p_phoneNumber.isEmpty()
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = (src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (p_phoneType!=-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone0000 { let _x = Phone0000(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone0000 {
        var res = Phone0000()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType0000*/>()
                            case 'phoneNumber'=>res.p_phoneNumber = r.readValue<String>()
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
        w.writeName('phoneType').writeValue(phoneType)
        w.writeName('phoneNumber').writeValue(phoneNumber)
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackPhone0000(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone0000>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone0000(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone0000>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount0000 <: MessageLite & TypedMessage<SocialAccount0000> & JsonSerializable & JsonDeserializable<SocialAccount0000> {
    private var account: SocialAccount0000_Oneof_Account

    public init(
        account!: SocialAccount0000_Oneof_Account = SocialAccount0000_Oneof_Account.None
    ) {
        this.account = account
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_innerInit()
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        match(account){case None=>true;case _=>false}
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount0000_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount0000_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount0000 { let _x = SocialAccount0000(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount0000 {
        var res = SocialAccount0000()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount0000_Oneof_Account>()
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
        w.writeName('account').writeValue(account)
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackSocialAccount0000(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount0000>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount0000(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount0000>(json)
}

public enum SocialAccount0000_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount0000_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount0000_Oneof_Account {
        var res = SocialAccount0000_Oneof_Account.None
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let caseName = r.readName()/*must be case*/
                        let caseValue = r.readValue<String>()
                        let valueName = r.readName()/*must be value*/
                        res = match (caseValue) {
                            case 'qq' => QQ(r.readValue())
                            case 'wechat' => WECHAT(r.readValue())
                            case _ => res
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
        match (this) {
            case QQ(v) => w.writeName('case').writeValue('qq').writeName('value').writeValue(v)
            case WECHAT(v) => w.writeName('case').writeValue('wechat').writeName('value').writeValue(v)
            case _ => ()
        }
        w.endObject()
    }
}

private type Example0000_Kind0000 = Int32
//@InteropV2[ArkTS] //enum value
private const Example0000_Kind0000__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example0000 <: MessageLite & TypedMessage<Example0000> & JsonSerializable & JsonDeserializable<Example0000> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example0000 { let m = Example0000(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example0000 {r.startObject();r.endObject();Example0000()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample0000(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example0000>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample0000(json: String): Array<Byte> {
    return Json2Message2Bytes<Example0000>(json)
}

//@InteropV2[ArkTS]
public class A0000 <: MessageLite & TypedMessage<A0000> & JsonSerializable & JsonDeserializable<A0000> {
    public let kind: RepeatedField<Int32/*Kind0000*/>

    public init(
        kind!: Array<Int32/*Kind0000*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind0000*/>(kind)
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
        m_init(kind)
        m_innerInit()
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, (_s.parseInt32())) } } else { s_add(kind, (src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A0000 { let _x = A0000(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A0000 {
        var res = A0000()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind0000*/>>())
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
        w.writeName('kind').writeValue(kind.getRawData())
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackA0000(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A0000>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA0000(json: String): Array<Byte> {
    return Json2Message2Bytes<A0000>(json)
}

private type PhoneType0000 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType0000__MOBILE00000: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType0000__HOME10000: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType0000__WORK20000: Int32 = 2

private type Kind0000 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind0000__KA0000: Int32 = 0
