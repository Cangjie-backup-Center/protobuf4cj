package p0

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
//import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Person <: MessageLite & TypedMessage<Person> & JsonSerializable & JsonDeserializable<Person> {
    var name: String
    var id: Int32
    var email: String
    var phones: RepeatedMessage<Phone>
    var socialAccounts: RepeatedMessage<SocialAccount>
    var associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone> = [],
        socialAccounts!: Array<SocialAccount> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = RepeatedMessage<Phone>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount>(socialAccounts)
        this.associates = MapField<String, String>(associates)
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!name.isEmpty()) { _x += 1 + binSize(name) }
        if (id != 0) { _x += 1 + varintSize(id) }
        if (!email.isEmpty()) { _x += 1 + binSize(email) }
        if (!phones.isEmpty()) { for (_i in phones) { _x += 1 + binSize(_i) } }
        if (!socialAccounts.isEmpty()) { for (_i in socialAccounts) { _x += 1 + binSize(_i) } }
        if (!associates.isEmpty()) { for ((_k, _v) in associates) { var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; _x += 1 + varintSize(_s) + _s } }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => name = src.parseString()
                case 2 => id = src.parseInt32()
                case 3 => email = src.parseString()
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
        if (!name.isEmpty()) { outappend(10); out.packBin(name) }
        if (id != 0) { outappend(16); out.packVarint(id) }
        if (!email.isEmpty()) { outappend(26); out.packBin(email) }
        if (!phones.isEmpty()) { for (_i in phones) { outappend(34); out.packVarint(_i.size); _i.pack(out) } }
        if (!socialAccounts.isEmpty()) { for (_i in socialAccounts) { outappend(42); out.packVarint(_i.size); _i.pack(out) } }
        if (!associates.isEmpty()) { for ((_k, _v) in associates) { outappend(50); var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; out.packVarint(_s); if (!_k.isEmpty()) { outappend(10); out.packBin(_k) }; if (!_v.isEmpty()) { outappend(18); out.packBin(_v) } } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Person { let _x = Person(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person {
        var res = Person()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount>>())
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
        if (!name.isEmpty()) { w.writeName('name').writeValue(name) }
        if (id != 0) { w.writeName('id').writeValue(id) }
        if (!email.isEmpty()) { w.writeName('email').writeValue(email) }
        if (!phones.isEmpty()) { w.writeName('phones').writeValue(phones.getRawData()) }
        if (!socialAccounts.isEmpty()) { w.writeName('socialAccounts').writeValue(socialAccounts.getRawData()) }
        if (!associates.isEmpty()) { w.writeName('associates').writeValue(associates.getRawData()) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackPerson(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson(json: String): Array<Byte> {
    return Json2Message2Bytes<Person>(json)
}

//@InteropV2[ArkTS]
public class Phone <: MessageLite & TypedMessage<Phone> & JsonSerializable & JsonDeserializable<Phone> {
    var phoneType: Int32/*PhoneType0*/
    var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType0*/ = 0i32,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (phoneType!=-1) { _x += 1 + sintSize(phoneType) }
        if (!phoneNumber.isEmpty()) { _x += 1 + binSize(phoneNumber) }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => phoneType = (src.parseInt32())
                case 2 => phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (phoneType!=-1) { outappend(8); out.packVarint(phoneType) }
        if (!phoneNumber.isEmpty()) { outappend(18); out.packBin(phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone { let _x = Phone(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone {
        var res = Phone()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.phoneType = r.readValue<Int32/*PhoneType0*/>()
                            case 'phoneNumber'=>res.phoneNumber = r.readValue<String>()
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
        if (phoneType!=-1) { w.writeName('phoneType').writeValue(phoneType) }
        if (!phoneNumber.isEmpty()) { w.writeName('phoneNumber').writeValue(phoneNumber) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackPhone(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount <: MessageLite & TypedMessage<SocialAccount> & JsonSerializable & JsonDeserializable<SocialAccount> {
    private var account: SocialAccount_Oneof_Account

    public init(
        account!: SocialAccount_Oneof_Account = SocialAccount_Oneof_Account.None
    ) {
        this.account = account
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

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => account = SocialAccount_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount { let _x = SocialAccount(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount {
        var res = SocialAccount()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount_Oneof_Account>()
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
        match (account) {
            case QQ(_v) => w.writeName('account').writeValue(account)
            case WECHAT(_v) => w.writeName('account').writeValue(account)
            case _ => ()
        }

        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackSocialAccount(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount>(json)
}

public enum SocialAccount_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount_Oneof_Account {
        var res = SocialAccount_Oneof_Account.None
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

private type Example_Kind = Int32
//@InteropV2[ArkTS] //enum value
private const Example_Kind__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example <: MessageLite & TypedMessage<Example> & JsonSerializable & JsonDeserializable<Example> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example { let m = Example(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example {r.startObject();r.endObject();Example()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample(json: String): Array<Byte> {
    return Json2Message2Bytes<Example>(json)
}

//@InteropV2[ArkTS]
public class A <: MessageLite & TypedMessage<A> & JsonSerializable & JsonDeserializable<A> {
    var kind: RepeatedField<Int32/*Kind*/>

    public init(
        kind!: Array<Int32/*Kind*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind*/>(kind)
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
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
    public static func fromBytes(src: BytesReader):A { let _x = A(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A {
        var res = A()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind*/>>())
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
        if (!kind.isEmpty()) { w.writeName('kind').writeValue(kind.getRawData()) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackA(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA(json: String): Array<Byte> {
    return Json2Message2Bytes<A>(json)
}

private type PhoneType0 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType0__MOBILE0: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType0__HOME1: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType0__WORK2: Int32 = 2

private type Kind = Int32
//@InteropV2[ArkTS] //enum value
private const Kind__KA: Int32 = 0
