package p0.big

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
////import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Person21 <: MessageLite & TypedMessage<Person21> & JsonSerializable & JsonDeserializable<Person21> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone21>
    public let socialAccounts: RepeatedMessage<SocialAccount21>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone21> = [],
        socialAccounts!: Array<SocialAccount21> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone21>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount21>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person21 { let _x = Person21(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person21 {
        var res = Person21()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone21>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount21>>())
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
public func unpackPerson21(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person21>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson21(json: String): Array<Byte> {
    return Json2Message2Bytes<Person21>(json)
}

//@InteropV2[ArkTS]
public class Phone21 <: MessageLite & TypedMessage<Phone21> & JsonSerializable & JsonDeserializable<Phone21> {
    private var p_phoneType: Int32/*PhoneType21*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType21*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType21*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone21 { let _x = Phone21(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone21 {
        var res = Phone21()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType21*/>()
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
public func unpackPhone21(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone21>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone21(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone21>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount21 <: MessageLite & TypedMessage<SocialAccount21> & JsonSerializable & JsonDeserializable<SocialAccount21> {
    private var account: SocialAccount21_Oneof_Account

    public init(
        account!: SocialAccount21_Oneof_Account = SocialAccount21_Oneof_Account.None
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
                case 1 => account = SocialAccount21_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount21_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount21 { let _x = SocialAccount21(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount21 {
        var res = SocialAccount21()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount21_Oneof_Account>()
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
public func unpackSocialAccount21(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount21>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount21(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount21>(json)
}

public enum SocialAccount21_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount21_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount21_Oneof_Account {
        var res = SocialAccount21_Oneof_Account.None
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

private type Example21_Kind21 = Int32
//@InteropV2[ArkTS] //enum value
private const Example21_Kind21__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example21 <: MessageLite & TypedMessage<Example21> & JsonSerializable & JsonDeserializable<Example21> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example21 { let m = Example21(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example21 {r.startObject();r.endObject();Example21()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample21(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example21>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample21(json: String): Array<Byte> {
    return Json2Message2Bytes<Example21>(json)
}

//@InteropV2[ArkTS]
public class A21 <: MessageLite & TypedMessage<A21> & JsonSerializable & JsonDeserializable<A21> {
    public let kind: RepeatedField<Int32/*Kind21*/>

    public init(
        kind!: Array<Int32/*Kind21*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind21*/>(kind)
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
    public static func fromBytes(src: BytesReader):A21 { let _x = A21(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A21 {
        var res = A21()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind21*/>>())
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
public func unpackA21(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A21>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA21(json: String): Array<Byte> {
    return Json2Message2Bytes<A21>(json)
}

//@InteropV2[ArkTS]
public class Person22 <: MessageLite & TypedMessage<Person22> & JsonSerializable & JsonDeserializable<Person22> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone22>
    public let socialAccounts: RepeatedMessage<SocialAccount22>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone22> = [],
        socialAccounts!: Array<SocialAccount22> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone22>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount22>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person22 { let _x = Person22(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person22 {
        var res = Person22()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone22>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount22>>())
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
public func unpackPerson22(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person22>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson22(json: String): Array<Byte> {
    return Json2Message2Bytes<Person22>(json)
}

//@InteropV2[ArkTS]
public class Phone22 <: MessageLite & TypedMessage<Phone22> & JsonSerializable & JsonDeserializable<Phone22> {
    private var p_phoneType: Int32/*PhoneType22*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType22*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType22*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone22 { let _x = Phone22(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone22 {
        var res = Phone22()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType22*/>()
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
public func unpackPhone22(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone22>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone22(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone22>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount22 <: MessageLite & TypedMessage<SocialAccount22> & JsonSerializable & JsonDeserializable<SocialAccount22> {
    private var account: SocialAccount22_Oneof_Account

    public init(
        account!: SocialAccount22_Oneof_Account = SocialAccount22_Oneof_Account.None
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
                case 1 => account = SocialAccount22_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount22_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount22 { let _x = SocialAccount22(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount22 {
        var res = SocialAccount22()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount22_Oneof_Account>()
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
public func unpackSocialAccount22(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount22>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount22(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount22>(json)
}

public enum SocialAccount22_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount22_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount22_Oneof_Account {
        var res = SocialAccount22_Oneof_Account.None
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

private type Example22_Kind22 = Int32
//@InteropV2[ArkTS] //enum value
private const Example22_Kind22__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example22 <: MessageLite & TypedMessage<Example22> & JsonSerializable & JsonDeserializable<Example22> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example22 { let m = Example22(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example22 {r.startObject();r.endObject();Example22()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample22(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example22>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample22(json: String): Array<Byte> {
    return Json2Message2Bytes<Example22>(json)
}

//@InteropV2[ArkTS]
public class A22 <: MessageLite & TypedMessage<A22> & JsonSerializable & JsonDeserializable<A22> {
    public let kind: RepeatedField<Int32/*Kind22*/>

    public init(
        kind!: Array<Int32/*Kind22*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind22*/>(kind)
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
    public static func fromBytes(src: BytesReader):A22 { let _x = A22(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A22 {
        var res = A22()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind22*/>>())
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
public func unpackA22(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A22>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA22(json: String): Array<Byte> {
    return Json2Message2Bytes<A22>(json)
}

//@InteropV2[ArkTS]
public class Person23 <: MessageLite & TypedMessage<Person23> & JsonSerializable & JsonDeserializable<Person23> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone23>
    public let socialAccounts: RepeatedMessage<SocialAccount23>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone23> = [],
        socialAccounts!: Array<SocialAccount23> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone23>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount23>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person23 { let _x = Person23(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person23 {
        var res = Person23()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone23>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount23>>())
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
public func unpackPerson23(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person23>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson23(json: String): Array<Byte> {
    return Json2Message2Bytes<Person23>(json)
}

//@InteropV2[ArkTS]
public class Phone23 <: MessageLite & TypedMessage<Phone23> & JsonSerializable & JsonDeserializable<Phone23> {
    private var p_phoneType: Int32/*PhoneType23*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType23*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType23*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone23 { let _x = Phone23(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone23 {
        var res = Phone23()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType23*/>()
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
public func unpackPhone23(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone23>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone23(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone23>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount23 <: MessageLite & TypedMessage<SocialAccount23> & JsonSerializable & JsonDeserializable<SocialAccount23> {
    private var account: SocialAccount23_Oneof_Account

    public init(
        account!: SocialAccount23_Oneof_Account = SocialAccount23_Oneof_Account.None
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
                case 1 => account = SocialAccount23_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount23_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount23 { let _x = SocialAccount23(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount23 {
        var res = SocialAccount23()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount23_Oneof_Account>()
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
public func unpackSocialAccount23(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount23>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount23(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount23>(json)
}

public enum SocialAccount23_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount23_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount23_Oneof_Account {
        var res = SocialAccount23_Oneof_Account.None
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

private type Example23_Kind23 = Int32
//@InteropV2[ArkTS] //enum value
private const Example23_Kind23__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example23 <: MessageLite & TypedMessage<Example23> & JsonSerializable & JsonDeserializable<Example23> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example23 { let m = Example23(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example23 {r.startObject();r.endObject();Example23()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample23(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example23>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample23(json: String): Array<Byte> {
    return Json2Message2Bytes<Example23>(json)
}

//@InteropV2[ArkTS]
public class A23 <: MessageLite & TypedMessage<A23> & JsonSerializable & JsonDeserializable<A23> {
    public let kind: RepeatedField<Int32/*Kind23*/>

    public init(
        kind!: Array<Int32/*Kind23*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind23*/>(kind)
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
    public static func fromBytes(src: BytesReader):A23 { let _x = A23(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A23 {
        var res = A23()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind23*/>>())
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
public func unpackA23(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A23>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA23(json: String): Array<Byte> {
    return Json2Message2Bytes<A23>(json)
}

//@InteropV2[ArkTS]
public class Person24 <: MessageLite & TypedMessage<Person24> & JsonSerializable & JsonDeserializable<Person24> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone24>
    public let socialAccounts: RepeatedMessage<SocialAccount24>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone24> = [],
        socialAccounts!: Array<SocialAccount24> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone24>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount24>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person24 { let _x = Person24(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person24 {
        var res = Person24()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone24>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount24>>())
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
public func unpackPerson24(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person24>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson24(json: String): Array<Byte> {
    return Json2Message2Bytes<Person24>(json)
}

//@InteropV2[ArkTS]
public class Phone24 <: MessageLite & TypedMessage<Phone24> & JsonSerializable & JsonDeserializable<Phone24> {
    private var p_phoneType: Int32/*PhoneType24*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType24*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType24*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone24 { let _x = Phone24(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone24 {
        var res = Phone24()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType24*/>()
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
public func unpackPhone24(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone24>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone24(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone24>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount24 <: MessageLite & TypedMessage<SocialAccount24> & JsonSerializable & JsonDeserializable<SocialAccount24> {
    private var account: SocialAccount24_Oneof_Account

    public init(
        account!: SocialAccount24_Oneof_Account = SocialAccount24_Oneof_Account.None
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
                case 1 => account = SocialAccount24_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount24_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount24 { let _x = SocialAccount24(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount24 {
        var res = SocialAccount24()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount24_Oneof_Account>()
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
public func unpackSocialAccount24(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount24>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount24(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount24>(json)
}

public enum SocialAccount24_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount24_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount24_Oneof_Account {
        var res = SocialAccount24_Oneof_Account.None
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

private type Example24_Kind24 = Int32
//@InteropV2[ArkTS] //enum value
private const Example24_Kind24__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example24 <: MessageLite & TypedMessage<Example24> & JsonSerializable & JsonDeserializable<Example24> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example24 { let m = Example24(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example24 {r.startObject();r.endObject();Example24()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample24(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example24>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample24(json: String): Array<Byte> {
    return Json2Message2Bytes<Example24>(json)
}

//@InteropV2[ArkTS]
public class A24 <: MessageLite & TypedMessage<A24> & JsonSerializable & JsonDeserializable<A24> {
    public let kind: RepeatedField<Int32/*Kind24*/>

    public init(
        kind!: Array<Int32/*Kind24*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind24*/>(kind)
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
    public static func fromBytes(src: BytesReader):A24 { let _x = A24(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A24 {
        var res = A24()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind24*/>>())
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
public func unpackA24(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A24>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA24(json: String): Array<Byte> {
    return Json2Message2Bytes<A24>(json)
}

//@InteropV2[ArkTS]
public class Person25 <: MessageLite & TypedMessage<Person25> & JsonSerializable & JsonDeserializable<Person25> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone25>
    public let socialAccounts: RepeatedMessage<SocialAccount25>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone25> = [],
        socialAccounts!: Array<SocialAccount25> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone25>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount25>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person25 { let _x = Person25(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person25 {
        var res = Person25()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone25>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount25>>())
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
public func unpackPerson25(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person25>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson25(json: String): Array<Byte> {
    return Json2Message2Bytes<Person25>(json)
}

//@InteropV2[ArkTS]
public class Phone25 <: MessageLite & TypedMessage<Phone25> & JsonSerializable & JsonDeserializable<Phone25> {
    private var p_phoneType: Int32/*PhoneType25*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType25*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType25*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone25 { let _x = Phone25(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone25 {
        var res = Phone25()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType25*/>()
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
public func unpackPhone25(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone25>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone25(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone25>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount25 <: MessageLite & TypedMessage<SocialAccount25> & JsonSerializable & JsonDeserializable<SocialAccount25> {
    private var account: SocialAccount25_Oneof_Account

    public init(
        account!: SocialAccount25_Oneof_Account = SocialAccount25_Oneof_Account.None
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
                case 1 => account = SocialAccount25_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount25_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount25 { let _x = SocialAccount25(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount25 {
        var res = SocialAccount25()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount25_Oneof_Account>()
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
public func unpackSocialAccount25(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount25>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount25(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount25>(json)
}

public enum SocialAccount25_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount25_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount25_Oneof_Account {
        var res = SocialAccount25_Oneof_Account.None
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

private type Example25_Kind25 = Int32
//@InteropV2[ArkTS] //enum value
private const Example25_Kind25__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example25 <: MessageLite & TypedMessage<Example25> & JsonSerializable & JsonDeserializable<Example25> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example25 { let m = Example25(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example25 {r.startObject();r.endObject();Example25()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample25(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example25>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample25(json: String): Array<Byte> {
    return Json2Message2Bytes<Example25>(json)
}

//@InteropV2[ArkTS]
public class A25 <: MessageLite & TypedMessage<A25> & JsonSerializable & JsonDeserializable<A25> {
    public let kind: RepeatedField<Int32/*Kind25*/>

    public init(
        kind!: Array<Int32/*Kind25*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind25*/>(kind)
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
    public static func fromBytes(src: BytesReader):A25 { let _x = A25(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A25 {
        var res = A25()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind25*/>>())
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
public func unpackA25(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A25>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA25(json: String): Array<Byte> {
    return Json2Message2Bytes<A25>(json)
}

//@InteropV2[ArkTS]
public class Person26 <: MessageLite & TypedMessage<Person26> & JsonSerializable & JsonDeserializable<Person26> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone26>
    public let socialAccounts: RepeatedMessage<SocialAccount26>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone26> = [],
        socialAccounts!: Array<SocialAccount26> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone26>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount26>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person26 { let _x = Person26(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person26 {
        var res = Person26()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone26>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount26>>())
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
public func unpackPerson26(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person26>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson26(json: String): Array<Byte> {
    return Json2Message2Bytes<Person26>(json)
}

//@InteropV2[ArkTS]
public class Phone26 <: MessageLite & TypedMessage<Phone26> & JsonSerializable & JsonDeserializable<Phone26> {
    private var p_phoneType: Int32/*PhoneType26*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType26*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType26*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone26 { let _x = Phone26(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone26 {
        var res = Phone26()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType26*/>()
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
public func unpackPhone26(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone26>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone26(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone26>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount26 <: MessageLite & TypedMessage<SocialAccount26> & JsonSerializable & JsonDeserializable<SocialAccount26> {
    private var account: SocialAccount26_Oneof_Account

    public init(
        account!: SocialAccount26_Oneof_Account = SocialAccount26_Oneof_Account.None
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
                case 1 => account = SocialAccount26_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount26_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount26 { let _x = SocialAccount26(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount26 {
        var res = SocialAccount26()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount26_Oneof_Account>()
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
public func unpackSocialAccount26(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount26>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount26(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount26>(json)
}

public enum SocialAccount26_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount26_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount26_Oneof_Account {
        var res = SocialAccount26_Oneof_Account.None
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

private type Example26_Kind26 = Int32
//@InteropV2[ArkTS] //enum value
private const Example26_Kind26__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example26 <: MessageLite & TypedMessage<Example26> & JsonSerializable & JsonDeserializable<Example26> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example26 { let m = Example26(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example26 {r.startObject();r.endObject();Example26()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample26(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example26>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample26(json: String): Array<Byte> {
    return Json2Message2Bytes<Example26>(json)
}

//@InteropV2[ArkTS]
public class A26 <: MessageLite & TypedMessage<A26> & JsonSerializable & JsonDeserializable<A26> {
    public let kind: RepeatedField<Int32/*Kind26*/>

    public init(
        kind!: Array<Int32/*Kind26*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind26*/>(kind)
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
    public static func fromBytes(src: BytesReader):A26 { let _x = A26(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A26 {
        var res = A26()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind26*/>>())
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
public func unpackA26(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A26>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA26(json: String): Array<Byte> {
    return Json2Message2Bytes<A26>(json)
}

//@InteropV2[ArkTS]
public class Person27 <: MessageLite & TypedMessage<Person27> & JsonSerializable & JsonDeserializable<Person27> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone27>
    public let socialAccounts: RepeatedMessage<SocialAccount27>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone27> = [],
        socialAccounts!: Array<SocialAccount27> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone27>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount27>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person27 { let _x = Person27(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person27 {
        var res = Person27()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone27>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount27>>())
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
public func unpackPerson27(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person27>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson27(json: String): Array<Byte> {
    return Json2Message2Bytes<Person27>(json)
}

//@InteropV2[ArkTS]
public class Phone27 <: MessageLite & TypedMessage<Phone27> & JsonSerializable & JsonDeserializable<Phone27> {
    private var p_phoneType: Int32/*PhoneType27*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType27*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType27*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone27 { let _x = Phone27(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone27 {
        var res = Phone27()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType27*/>()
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
public func unpackPhone27(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone27>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone27(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone27>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount27 <: MessageLite & TypedMessage<SocialAccount27> & JsonSerializable & JsonDeserializable<SocialAccount27> {
    private var account: SocialAccount27_Oneof_Account

    public init(
        account!: SocialAccount27_Oneof_Account = SocialAccount27_Oneof_Account.None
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
                case 1 => account = SocialAccount27_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount27_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount27 { let _x = SocialAccount27(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount27 {
        var res = SocialAccount27()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount27_Oneof_Account>()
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
public func unpackSocialAccount27(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount27>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount27(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount27>(json)
}

public enum SocialAccount27_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount27_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount27_Oneof_Account {
        var res = SocialAccount27_Oneof_Account.None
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

private type Example27_Kind27 = Int32
//@InteropV2[ArkTS] //enum value
private const Example27_Kind27__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example27 <: MessageLite & TypedMessage<Example27> & JsonSerializable & JsonDeserializable<Example27> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example27 { let m = Example27(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example27 {r.startObject();r.endObject();Example27()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample27(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example27>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample27(json: String): Array<Byte> {
    return Json2Message2Bytes<Example27>(json)
}

//@InteropV2[ArkTS]
public class A27 <: MessageLite & TypedMessage<A27> & JsonSerializable & JsonDeserializable<A27> {
    public let kind: RepeatedField<Int32/*Kind27*/>

    public init(
        kind!: Array<Int32/*Kind27*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind27*/>(kind)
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
    public static func fromBytes(src: BytesReader):A27 { let _x = A27(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A27 {
        var res = A27()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind27*/>>())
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
public func unpackA27(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A27>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA27(json: String): Array<Byte> {
    return Json2Message2Bytes<A27>(json)
}

//@InteropV2[ArkTS]
public class Person28 <: MessageLite & TypedMessage<Person28> & JsonSerializable & JsonDeserializable<Person28> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone28>
    public let socialAccounts: RepeatedMessage<SocialAccount28>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone28> = [],
        socialAccounts!: Array<SocialAccount28> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone28>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount28>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person28 { let _x = Person28(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person28 {
        var res = Person28()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone28>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount28>>())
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
public func unpackPerson28(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person28>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson28(json: String): Array<Byte> {
    return Json2Message2Bytes<Person28>(json)
}

//@InteropV2[ArkTS]
public class Phone28 <: MessageLite & TypedMessage<Phone28> & JsonSerializable & JsonDeserializable<Phone28> {
    private var p_phoneType: Int32/*PhoneType28*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType28*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType28*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone28 { let _x = Phone28(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone28 {
        var res = Phone28()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType28*/>()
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
public func unpackPhone28(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone28>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone28(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone28>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount28 <: MessageLite & TypedMessage<SocialAccount28> & JsonSerializable & JsonDeserializable<SocialAccount28> {
    private var account: SocialAccount28_Oneof_Account

    public init(
        account!: SocialAccount28_Oneof_Account = SocialAccount28_Oneof_Account.None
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
                case 1 => account = SocialAccount28_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount28_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount28 { let _x = SocialAccount28(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount28 {
        var res = SocialAccount28()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount28_Oneof_Account>()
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
public func unpackSocialAccount28(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount28>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount28(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount28>(json)
}

public enum SocialAccount28_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount28_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount28_Oneof_Account {
        var res = SocialAccount28_Oneof_Account.None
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

private type Example28_Kind28 = Int32
//@InteropV2[ArkTS] //enum value
private const Example28_Kind28__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example28 <: MessageLite & TypedMessage<Example28> & JsonSerializable & JsonDeserializable<Example28> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example28 { let m = Example28(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example28 {r.startObject();r.endObject();Example28()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample28(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example28>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample28(json: String): Array<Byte> {
    return Json2Message2Bytes<Example28>(json)
}

//@InteropV2[ArkTS]
public class A28 <: MessageLite & TypedMessage<A28> & JsonSerializable & JsonDeserializable<A28> {
    public let kind: RepeatedField<Int32/*Kind28*/>

    public init(
        kind!: Array<Int32/*Kind28*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind28*/>(kind)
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
    public static func fromBytes(src: BytesReader):A28 { let _x = A28(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A28 {
        var res = A28()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind28*/>>())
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
public func unpackA28(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A28>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA28(json: String): Array<Byte> {
    return Json2Message2Bytes<A28>(json)
}

//@InteropV2[ArkTS]
public class Person29 <: MessageLite & TypedMessage<Person29> & JsonSerializable & JsonDeserializable<Person29> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone29>
    public let socialAccounts: RepeatedMessage<SocialAccount29>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone29> = [],
        socialAccounts!: Array<SocialAccount29> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone29>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount29>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person29 { let _x = Person29(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person29 {
        var res = Person29()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone29>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount29>>())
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
public func unpackPerson29(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person29>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson29(json: String): Array<Byte> {
    return Json2Message2Bytes<Person29>(json)
}

//@InteropV2[ArkTS]
public class Phone29 <: MessageLite & TypedMessage<Phone29> & JsonSerializable & JsonDeserializable<Phone29> {
    private var p_phoneType: Int32/*PhoneType29*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType29*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType29*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone29 { let _x = Phone29(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone29 {
        var res = Phone29()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType29*/>()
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
public func unpackPhone29(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone29>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone29(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone29>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount29 <: MessageLite & TypedMessage<SocialAccount29> & JsonSerializable & JsonDeserializable<SocialAccount29> {
    private var account: SocialAccount29_Oneof_Account

    public init(
        account!: SocialAccount29_Oneof_Account = SocialAccount29_Oneof_Account.None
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
                case 1 => account = SocialAccount29_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount29_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount29 { let _x = SocialAccount29(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount29 {
        var res = SocialAccount29()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount29_Oneof_Account>()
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
public func unpackSocialAccount29(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount29>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount29(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount29>(json)
}

public enum SocialAccount29_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount29_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount29_Oneof_Account {
        var res = SocialAccount29_Oneof_Account.None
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

private type Example29_Kind29 = Int32
//@InteropV2[ArkTS] //enum value
private const Example29_Kind29__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example29 <: MessageLite & TypedMessage<Example29> & JsonSerializable & JsonDeserializable<Example29> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example29 { let m = Example29(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example29 {r.startObject();r.endObject();Example29()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample29(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example29>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample29(json: String): Array<Byte> {
    return Json2Message2Bytes<Example29>(json)
}

//@InteropV2[ArkTS]
public class A29 <: MessageLite & TypedMessage<A29> & JsonSerializable & JsonDeserializable<A29> {
    public let kind: RepeatedField<Int32/*Kind29*/>

    public init(
        kind!: Array<Int32/*Kind29*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind29*/>(kind)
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
    public static func fromBytes(src: BytesReader):A29 { let _x = A29(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A29 {
        var res = A29()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind29*/>>())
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
public func unpackA29(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A29>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA29(json: String): Array<Byte> {
    return Json2Message2Bytes<A29>(json)
}

//@InteropV2[ArkTS]
public class Person210 <: MessageLite & TypedMessage<Person210> & JsonSerializable & JsonDeserializable<Person210> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone210>
    public let socialAccounts: RepeatedMessage<SocialAccount210>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone210> = [],
        socialAccounts!: Array<SocialAccount210> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone210>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount210>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person210 { let _x = Person210(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person210 {
        var res = Person210()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone210>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount210>>())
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
public func unpackPerson210(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person210>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson210(json: String): Array<Byte> {
    return Json2Message2Bytes<Person210>(json)
}

//@InteropV2[ArkTS]
public class Phone210 <: MessageLite & TypedMessage<Phone210> & JsonSerializable & JsonDeserializable<Phone210> {
    private var p_phoneType: Int32/*PhoneType210*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType210*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType210*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone210 { let _x = Phone210(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone210 {
        var res = Phone210()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType210*/>()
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
public func unpackPhone210(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone210>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone210(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone210>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount210 <: MessageLite & TypedMessage<SocialAccount210> & JsonSerializable & JsonDeserializable<SocialAccount210> {
    private var account: SocialAccount210_Oneof_Account

    public init(
        account!: SocialAccount210_Oneof_Account = SocialAccount210_Oneof_Account.None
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
                case 1 => account = SocialAccount210_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount210_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount210 { let _x = SocialAccount210(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount210 {
        var res = SocialAccount210()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount210_Oneof_Account>()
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
public func unpackSocialAccount210(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount210>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount210(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount210>(json)
}

public enum SocialAccount210_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount210_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount210_Oneof_Account {
        var res = SocialAccount210_Oneof_Account.None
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

private type Example210_Kind210 = Int32
//@InteropV2[ArkTS] //enum value
private const Example210_Kind210__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example210 <: MessageLite & TypedMessage<Example210> & JsonSerializable & JsonDeserializable<Example210> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example210 { let m = Example210(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example210 {r.startObject();r.endObject();Example210()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample210(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example210>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample210(json: String): Array<Byte> {
    return Json2Message2Bytes<Example210>(json)
}

//@InteropV2[ArkTS]
public class A210 <: MessageLite & TypedMessage<A210> & JsonSerializable & JsonDeserializable<A210> {
    public let kind: RepeatedField<Int32/*Kind210*/>

    public init(
        kind!: Array<Int32/*Kind210*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind210*/>(kind)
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
    public static func fromBytes(src: BytesReader):A210 { let _x = A210(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A210 {
        var res = A210()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind210*/>>())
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
public func unpackA210(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A210>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA210(json: String): Array<Byte> {
    return Json2Message2Bytes<A210>(json)
}

private type PhoneType21 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType21__MOBILE210: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType21__HOME121: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType21__WORK221: Int32 = 2

private type Kind21 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind21__KA21: Int32 = 0

private type PhoneType22 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType22__MOBILE220: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType22__HOME122: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType22__WORK222: Int32 = 2

private type Kind22 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind22__KA22: Int32 = 0

private type PhoneType23 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType23__MOBILE230: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType23__HOME123: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType23__WORK223: Int32 = 2

private type Kind23 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind23__KA23: Int32 = 0

private type PhoneType24 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType24__MOBILE240: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType24__HOME124: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType24__WORK224: Int32 = 2

private type Kind24 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind24__KA24: Int32 = 0

private type PhoneType25 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType25__MOBILE250: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType25__HOME125: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType25__WORK225: Int32 = 2

private type Kind25 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind25__KA25: Int32 = 0

private type PhoneType26 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType26__MOBILE260: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType26__HOME126: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType26__WORK226: Int32 = 2

private type Kind26 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind26__KA26: Int32 = 0

private type PhoneType27 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType27__MOBILE270: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType27__HOME127: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType27__WORK227: Int32 = 2

private type Kind27 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind27__KA27: Int32 = 0

private type PhoneType28 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType28__MOBILE280: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType28__HOME128: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType28__WORK228: Int32 = 2

private type Kind28 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind28__KA28: Int32 = 0

private type PhoneType29 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType29__MOBILE290: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType29__HOME129: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType29__WORK229: Int32 = 2

private type Kind29 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind29__KA29: Int32 = 0

private type PhoneType210 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType210__MOBILE2100: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType210__HOME1210: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType210__WORK2210: Int32 = 2

private type Kind210 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind210__KA210: Int32 = 0
