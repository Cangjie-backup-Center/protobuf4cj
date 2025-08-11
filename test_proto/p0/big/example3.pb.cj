package p0.big

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
////import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Person31 <: MessageLite & TypedMessage<Person31> & JsonSerializable & JsonDeserializable<Person31> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone31>
    public let socialAccounts: RepeatedMessage<SocialAccount31>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone31> = [],
        socialAccounts!: Array<SocialAccount31> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone31>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount31>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person31 { let _x = Person31(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person31 {
        var res = Person31()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone31>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount31>>())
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
public func unpackPerson31(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person31>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson31(json: String): Array<Byte> {
    return Json2Message2Bytes<Person31>(json)
}

//@InteropV2[ArkTS]
public class Phone31 <: MessageLite & TypedMessage<Phone31> & JsonSerializable & JsonDeserializable<Phone31> {
    private var p_phoneType: Int32/*PhoneType31*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType31*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType31*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone31 { let _x = Phone31(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone31 {
        var res = Phone31()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType31*/>()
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
public func unpackPhone31(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone31>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone31(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone31>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount31 <: MessageLite & TypedMessage<SocialAccount31> & JsonSerializable & JsonDeserializable<SocialAccount31> {
    private var account: SocialAccount31_Oneof_Account

    public init(
        account!: SocialAccount31_Oneof_Account = SocialAccount31_Oneof_Account.None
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
                case 1 => account = SocialAccount31_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount31_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount31 { let _x = SocialAccount31(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount31 {
        var res = SocialAccount31()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount31_Oneof_Account>()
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
public func unpackSocialAccount31(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount31>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount31(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount31>(json)
}

public enum SocialAccount31_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount31_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount31_Oneof_Account {
        var res = SocialAccount31_Oneof_Account.None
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

private type Example31_Kind31 = Int32
//@InteropV2[ArkTS] //enum value
private const Example31_Kind31__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example31 <: MessageLite & TypedMessage<Example31> & JsonSerializable & JsonDeserializable<Example31> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example31 { let m = Example31(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example31 {r.startObject();r.endObject();Example31()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample31(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example31>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample31(json: String): Array<Byte> {
    return Json2Message2Bytes<Example31>(json)
}

//@InteropV2[ArkTS]
public class A31 <: MessageLite & TypedMessage<A31> & JsonSerializable & JsonDeserializable<A31> {
    public let kind: RepeatedField<Int32/*Kind31*/>

    public init(
        kind!: Array<Int32/*Kind31*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind31*/>(kind)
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
    public static func fromBytes(src: BytesReader):A31 { let _x = A31(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A31 {
        var res = A31()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind31*/>>())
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
public func unpackA31(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A31>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA31(json: String): Array<Byte> {
    return Json2Message2Bytes<A31>(json)
}

//@InteropV2[ArkTS]
public class Person32 <: MessageLite & TypedMessage<Person32> & JsonSerializable & JsonDeserializable<Person32> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone32>
    public let socialAccounts: RepeatedMessage<SocialAccount32>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone32> = [],
        socialAccounts!: Array<SocialAccount32> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone32>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount32>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person32 { let _x = Person32(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person32 {
        var res = Person32()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone32>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount32>>())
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
public func unpackPerson32(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person32>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson32(json: String): Array<Byte> {
    return Json2Message2Bytes<Person32>(json)
}

//@InteropV2[ArkTS]
public class Phone32 <: MessageLite & TypedMessage<Phone32> & JsonSerializable & JsonDeserializable<Phone32> {
    private var p_phoneType: Int32/*PhoneType32*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType32*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType32*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone32 { let _x = Phone32(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone32 {
        var res = Phone32()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType32*/>()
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
public func unpackPhone32(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone32>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone32(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone32>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount32 <: MessageLite & TypedMessage<SocialAccount32> & JsonSerializable & JsonDeserializable<SocialAccount32> {
    private var account: SocialAccount32_Oneof_Account

    public init(
        account!: SocialAccount32_Oneof_Account = SocialAccount32_Oneof_Account.None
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
                case 1 => account = SocialAccount32_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount32_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount32 { let _x = SocialAccount32(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount32 {
        var res = SocialAccount32()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount32_Oneof_Account>()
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
public func unpackSocialAccount32(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount32>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount32(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount32>(json)
}

public enum SocialAccount32_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount32_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount32_Oneof_Account {
        var res = SocialAccount32_Oneof_Account.None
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

private type Example32_Kind32 = Int32
//@InteropV2[ArkTS] //enum value
private const Example32_Kind32__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example32 <: MessageLite & TypedMessage<Example32> & JsonSerializable & JsonDeserializable<Example32> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example32 { let m = Example32(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example32 {r.startObject();r.endObject();Example32()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample32(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example32>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample32(json: String): Array<Byte> {
    return Json2Message2Bytes<Example32>(json)
}

//@InteropV2[ArkTS]
public class A32 <: MessageLite & TypedMessage<A32> & JsonSerializable & JsonDeserializable<A32> {
    public let kind: RepeatedField<Int32/*Kind32*/>

    public init(
        kind!: Array<Int32/*Kind32*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind32*/>(kind)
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
    public static func fromBytes(src: BytesReader):A32 { let _x = A32(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A32 {
        var res = A32()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind32*/>>())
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
public func unpackA32(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A32>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA32(json: String): Array<Byte> {
    return Json2Message2Bytes<A32>(json)
}

//@InteropV2[ArkTS]
public class Person33 <: MessageLite & TypedMessage<Person33> & JsonSerializable & JsonDeserializable<Person33> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone33>
    public let socialAccounts: RepeatedMessage<SocialAccount33>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone33> = [],
        socialAccounts!: Array<SocialAccount33> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone33>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount33>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person33 { let _x = Person33(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person33 {
        var res = Person33()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone33>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount33>>())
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
public func unpackPerson33(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person33>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson33(json: String): Array<Byte> {
    return Json2Message2Bytes<Person33>(json)
}

//@InteropV2[ArkTS]
public class Phone33 <: MessageLite & TypedMessage<Phone33> & JsonSerializable & JsonDeserializable<Phone33> {
    private var p_phoneType: Int32/*PhoneType33*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType33*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType33*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone33 { let _x = Phone33(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone33 {
        var res = Phone33()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType33*/>()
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
public func unpackPhone33(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone33>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone33(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone33>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount33 <: MessageLite & TypedMessage<SocialAccount33> & JsonSerializable & JsonDeserializable<SocialAccount33> {
    private var account: SocialAccount33_Oneof_Account

    public init(
        account!: SocialAccount33_Oneof_Account = SocialAccount33_Oneof_Account.None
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
                case 1 => account = SocialAccount33_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount33_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount33 { let _x = SocialAccount33(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount33 {
        var res = SocialAccount33()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount33_Oneof_Account>()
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
public func unpackSocialAccount33(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount33>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount33(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount33>(json)
}

public enum SocialAccount33_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount33_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount33_Oneof_Account {
        var res = SocialAccount33_Oneof_Account.None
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

private type Example33_Kind33 = Int32
//@InteropV2[ArkTS] //enum value
private const Example33_Kind33__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example33 <: MessageLite & TypedMessage<Example33> & JsonSerializable & JsonDeserializable<Example33> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example33 { let m = Example33(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example33 {r.startObject();r.endObject();Example33()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample33(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example33>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample33(json: String): Array<Byte> {
    return Json2Message2Bytes<Example33>(json)
}

//@InteropV2[ArkTS]
public class A33 <: MessageLite & TypedMessage<A33> & JsonSerializable & JsonDeserializable<A33> {
    public let kind: RepeatedField<Int32/*Kind33*/>

    public init(
        kind!: Array<Int32/*Kind33*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind33*/>(kind)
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
    public static func fromBytes(src: BytesReader):A33 { let _x = A33(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A33 {
        var res = A33()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind33*/>>())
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
public func unpackA33(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A33>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA33(json: String): Array<Byte> {
    return Json2Message2Bytes<A33>(json)
}

//@InteropV2[ArkTS]
public class Person34 <: MessageLite & TypedMessage<Person34> & JsonSerializable & JsonDeserializable<Person34> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone34>
    public let socialAccounts: RepeatedMessage<SocialAccount34>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone34> = [],
        socialAccounts!: Array<SocialAccount34> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone34>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount34>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person34 { let _x = Person34(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person34 {
        var res = Person34()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone34>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount34>>())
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
public func unpackPerson34(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person34>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson34(json: String): Array<Byte> {
    return Json2Message2Bytes<Person34>(json)
}

//@InteropV2[ArkTS]
public class Phone34 <: MessageLite & TypedMessage<Phone34> & JsonSerializable & JsonDeserializable<Phone34> {
    private var p_phoneType: Int32/*PhoneType34*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType34*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType34*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone34 { let _x = Phone34(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone34 {
        var res = Phone34()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType34*/>()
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
public func unpackPhone34(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone34>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone34(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone34>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount34 <: MessageLite & TypedMessage<SocialAccount34> & JsonSerializable & JsonDeserializable<SocialAccount34> {
    private var account: SocialAccount34_Oneof_Account

    public init(
        account!: SocialAccount34_Oneof_Account = SocialAccount34_Oneof_Account.None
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
                case 1 => account = SocialAccount34_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount34_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount34 { let _x = SocialAccount34(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount34 {
        var res = SocialAccount34()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount34_Oneof_Account>()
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
public func unpackSocialAccount34(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount34>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount34(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount34>(json)
}

public enum SocialAccount34_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount34_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount34_Oneof_Account {
        var res = SocialAccount34_Oneof_Account.None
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

private type Example34_Kind34 = Int32
//@InteropV2[ArkTS] //enum value
private const Example34_Kind34__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example34 <: MessageLite & TypedMessage<Example34> & JsonSerializable & JsonDeserializable<Example34> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example34 { let m = Example34(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example34 {r.startObject();r.endObject();Example34()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample34(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example34>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample34(json: String): Array<Byte> {
    return Json2Message2Bytes<Example34>(json)
}

//@InteropV2[ArkTS]
public class A34 <: MessageLite & TypedMessage<A34> & JsonSerializable & JsonDeserializable<A34> {
    public let kind: RepeatedField<Int32/*Kind34*/>

    public init(
        kind!: Array<Int32/*Kind34*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind34*/>(kind)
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
    public static func fromBytes(src: BytesReader):A34 { let _x = A34(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A34 {
        var res = A34()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind34*/>>())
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
public func unpackA34(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A34>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA34(json: String): Array<Byte> {
    return Json2Message2Bytes<A34>(json)
}

//@InteropV2[ArkTS]
public class Person35 <: MessageLite & TypedMessage<Person35> & JsonSerializable & JsonDeserializable<Person35> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone35>
    public let socialAccounts: RepeatedMessage<SocialAccount35>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone35> = [],
        socialAccounts!: Array<SocialAccount35> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone35>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount35>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person35 { let _x = Person35(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person35 {
        var res = Person35()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone35>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount35>>())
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
public func unpackPerson35(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person35>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson35(json: String): Array<Byte> {
    return Json2Message2Bytes<Person35>(json)
}

//@InteropV2[ArkTS]
public class Phone35 <: MessageLite & TypedMessage<Phone35> & JsonSerializable & JsonDeserializable<Phone35> {
    private var p_phoneType: Int32/*PhoneType35*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType35*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType35*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone35 { let _x = Phone35(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone35 {
        var res = Phone35()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType35*/>()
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
public func unpackPhone35(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone35>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone35(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone35>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount35 <: MessageLite & TypedMessage<SocialAccount35> & JsonSerializable & JsonDeserializable<SocialAccount35> {
    private var account: SocialAccount35_Oneof_Account

    public init(
        account!: SocialAccount35_Oneof_Account = SocialAccount35_Oneof_Account.None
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
                case 1 => account = SocialAccount35_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount35_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount35 { let _x = SocialAccount35(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount35 {
        var res = SocialAccount35()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount35_Oneof_Account>()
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
public func unpackSocialAccount35(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount35>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount35(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount35>(json)
}

public enum SocialAccount35_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount35_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount35_Oneof_Account {
        var res = SocialAccount35_Oneof_Account.None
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

private type Example35_Kind35 = Int32
//@InteropV2[ArkTS] //enum value
private const Example35_Kind35__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example35 <: MessageLite & TypedMessage<Example35> & JsonSerializable & JsonDeserializable<Example35> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example35 { let m = Example35(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example35 {r.startObject();r.endObject();Example35()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample35(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example35>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample35(json: String): Array<Byte> {
    return Json2Message2Bytes<Example35>(json)
}

//@InteropV2[ArkTS]
public class A35 <: MessageLite & TypedMessage<A35> & JsonSerializable & JsonDeserializable<A35> {
    public let kind: RepeatedField<Int32/*Kind35*/>

    public init(
        kind!: Array<Int32/*Kind35*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind35*/>(kind)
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
    public static func fromBytes(src: BytesReader):A35 { let _x = A35(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A35 {
        var res = A35()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind35*/>>())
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
public func unpackA35(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A35>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA35(json: String): Array<Byte> {
    return Json2Message2Bytes<A35>(json)
}

//@InteropV2[ArkTS]
public class Person36 <: MessageLite & TypedMessage<Person36> & JsonSerializable & JsonDeserializable<Person36> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone36>
    public let socialAccounts: RepeatedMessage<SocialAccount36>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone36> = [],
        socialAccounts!: Array<SocialAccount36> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone36>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount36>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person36 { let _x = Person36(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person36 {
        var res = Person36()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone36>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount36>>())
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
public func unpackPerson36(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person36>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson36(json: String): Array<Byte> {
    return Json2Message2Bytes<Person36>(json)
}

//@InteropV2[ArkTS]
public class Phone36 <: MessageLite & TypedMessage<Phone36> & JsonSerializable & JsonDeserializable<Phone36> {
    private var p_phoneType: Int32/*PhoneType36*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType36*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType36*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone36 { let _x = Phone36(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone36 {
        var res = Phone36()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType36*/>()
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
public func unpackPhone36(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone36>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone36(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone36>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount36 <: MessageLite & TypedMessage<SocialAccount36> & JsonSerializable & JsonDeserializable<SocialAccount36> {
    private var account: SocialAccount36_Oneof_Account

    public init(
        account!: SocialAccount36_Oneof_Account = SocialAccount36_Oneof_Account.None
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
                case 1 => account = SocialAccount36_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount36_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount36 { let _x = SocialAccount36(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount36 {
        var res = SocialAccount36()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount36_Oneof_Account>()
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
public func unpackSocialAccount36(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount36>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount36(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount36>(json)
}

public enum SocialAccount36_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount36_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount36_Oneof_Account {
        var res = SocialAccount36_Oneof_Account.None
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

private type Example36_Kind36 = Int32
//@InteropV2[ArkTS] //enum value
private const Example36_Kind36__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example36 <: MessageLite & TypedMessage<Example36> & JsonSerializable & JsonDeserializable<Example36> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example36 { let m = Example36(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example36 {r.startObject();r.endObject();Example36()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample36(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example36>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample36(json: String): Array<Byte> {
    return Json2Message2Bytes<Example36>(json)
}

//@InteropV2[ArkTS]
public class A36 <: MessageLite & TypedMessage<A36> & JsonSerializable & JsonDeserializable<A36> {
    public let kind: RepeatedField<Int32/*Kind36*/>

    public init(
        kind!: Array<Int32/*Kind36*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind36*/>(kind)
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
    public static func fromBytes(src: BytesReader):A36 { let _x = A36(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A36 {
        var res = A36()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind36*/>>())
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
public func unpackA36(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A36>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA36(json: String): Array<Byte> {
    return Json2Message2Bytes<A36>(json)
}

//@InteropV2[ArkTS]
public class Person37 <: MessageLite & TypedMessage<Person37> & JsonSerializable & JsonDeserializable<Person37> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone37>
    public let socialAccounts: RepeatedMessage<SocialAccount37>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone37> = [],
        socialAccounts!: Array<SocialAccount37> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone37>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount37>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person37 { let _x = Person37(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person37 {
        var res = Person37()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone37>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount37>>())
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
public func unpackPerson37(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person37>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson37(json: String): Array<Byte> {
    return Json2Message2Bytes<Person37>(json)
}

//@InteropV2[ArkTS]
public class Phone37 <: MessageLite & TypedMessage<Phone37> & JsonSerializable & JsonDeserializable<Phone37> {
    private var p_phoneType: Int32/*PhoneType37*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType37*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType37*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone37 { let _x = Phone37(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone37 {
        var res = Phone37()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType37*/>()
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
public func unpackPhone37(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone37>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone37(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone37>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount37 <: MessageLite & TypedMessage<SocialAccount37> & JsonSerializable & JsonDeserializable<SocialAccount37> {
    private var account: SocialAccount37_Oneof_Account

    public init(
        account!: SocialAccount37_Oneof_Account = SocialAccount37_Oneof_Account.None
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
                case 1 => account = SocialAccount37_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount37_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount37 { let _x = SocialAccount37(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount37 {
        var res = SocialAccount37()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount37_Oneof_Account>()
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
public func unpackSocialAccount37(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount37>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount37(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount37>(json)
}

public enum SocialAccount37_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount37_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount37_Oneof_Account {
        var res = SocialAccount37_Oneof_Account.None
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

private type Example37_Kind37 = Int32
//@InteropV2[ArkTS] //enum value
private const Example37_Kind37__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example37 <: MessageLite & TypedMessage<Example37> & JsonSerializable & JsonDeserializable<Example37> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example37 { let m = Example37(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example37 {r.startObject();r.endObject();Example37()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample37(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example37>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample37(json: String): Array<Byte> {
    return Json2Message2Bytes<Example37>(json)
}

//@InteropV2[ArkTS]
public class A37 <: MessageLite & TypedMessage<A37> & JsonSerializable & JsonDeserializable<A37> {
    public let kind: RepeatedField<Int32/*Kind37*/>

    public init(
        kind!: Array<Int32/*Kind37*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind37*/>(kind)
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
    public static func fromBytes(src: BytesReader):A37 { let _x = A37(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A37 {
        var res = A37()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind37*/>>())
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
public func unpackA37(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A37>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA37(json: String): Array<Byte> {
    return Json2Message2Bytes<A37>(json)
}

//@InteropV2[ArkTS]
public class Person38 <: MessageLite & TypedMessage<Person38> & JsonSerializable & JsonDeserializable<Person38> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone38>
    public let socialAccounts: RepeatedMessage<SocialAccount38>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone38> = [],
        socialAccounts!: Array<SocialAccount38> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone38>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount38>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person38 { let _x = Person38(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person38 {
        var res = Person38()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone38>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount38>>())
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
public func unpackPerson38(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person38>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson38(json: String): Array<Byte> {
    return Json2Message2Bytes<Person38>(json)
}

//@InteropV2[ArkTS]
public class Phone38 <: MessageLite & TypedMessage<Phone38> & JsonSerializable & JsonDeserializable<Phone38> {
    private var p_phoneType: Int32/*PhoneType38*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType38*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType38*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone38 { let _x = Phone38(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone38 {
        var res = Phone38()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType38*/>()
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
public func unpackPhone38(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone38>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone38(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone38>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount38 <: MessageLite & TypedMessage<SocialAccount38> & JsonSerializable & JsonDeserializable<SocialAccount38> {
    private var account: SocialAccount38_Oneof_Account

    public init(
        account!: SocialAccount38_Oneof_Account = SocialAccount38_Oneof_Account.None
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
                case 1 => account = SocialAccount38_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount38_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount38 { let _x = SocialAccount38(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount38 {
        var res = SocialAccount38()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount38_Oneof_Account>()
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
public func unpackSocialAccount38(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount38>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount38(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount38>(json)
}

public enum SocialAccount38_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount38_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount38_Oneof_Account {
        var res = SocialAccount38_Oneof_Account.None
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

private type Example38_Kind38 = Int32
//@InteropV2[ArkTS] //enum value
private const Example38_Kind38__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example38 <: MessageLite & TypedMessage<Example38> & JsonSerializable & JsonDeserializable<Example38> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example38 { let m = Example38(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example38 {r.startObject();r.endObject();Example38()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample38(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example38>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample38(json: String): Array<Byte> {
    return Json2Message2Bytes<Example38>(json)
}

//@InteropV2[ArkTS]
public class A38 <: MessageLite & TypedMessage<A38> & JsonSerializable & JsonDeserializable<A38> {
    public let kind: RepeatedField<Int32/*Kind38*/>

    public init(
        kind!: Array<Int32/*Kind38*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind38*/>(kind)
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
    public static func fromBytes(src: BytesReader):A38 { let _x = A38(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A38 {
        var res = A38()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind38*/>>())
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
public func unpackA38(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A38>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA38(json: String): Array<Byte> {
    return Json2Message2Bytes<A38>(json)
}

//@InteropV2[ArkTS]
public class Person39 <: MessageLite & TypedMessage<Person39> & JsonSerializable & JsonDeserializable<Person39> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone39>
    public let socialAccounts: RepeatedMessage<SocialAccount39>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone39> = [],
        socialAccounts!: Array<SocialAccount39> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone39>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount39>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person39 { let _x = Person39(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person39 {
        var res = Person39()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone39>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount39>>())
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
public func unpackPerson39(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person39>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson39(json: String): Array<Byte> {
    return Json2Message2Bytes<Person39>(json)
}

//@InteropV2[ArkTS]
public class Phone39 <: MessageLite & TypedMessage<Phone39> & JsonSerializable & JsonDeserializable<Phone39> {
    private var p_phoneType: Int32/*PhoneType39*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType39*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType39*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone39 { let _x = Phone39(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone39 {
        var res = Phone39()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType39*/>()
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
public func unpackPhone39(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone39>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone39(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone39>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount39 <: MessageLite & TypedMessage<SocialAccount39> & JsonSerializable & JsonDeserializable<SocialAccount39> {
    private var account: SocialAccount39_Oneof_Account

    public init(
        account!: SocialAccount39_Oneof_Account = SocialAccount39_Oneof_Account.None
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
                case 1 => account = SocialAccount39_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount39_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount39 { let _x = SocialAccount39(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount39 {
        var res = SocialAccount39()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount39_Oneof_Account>()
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
public func unpackSocialAccount39(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount39>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount39(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount39>(json)
}

public enum SocialAccount39_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount39_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount39_Oneof_Account {
        var res = SocialAccount39_Oneof_Account.None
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

private type Example39_Kind39 = Int32
//@InteropV2[ArkTS] //enum value
private const Example39_Kind39__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example39 <: MessageLite & TypedMessage<Example39> & JsonSerializable & JsonDeserializable<Example39> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example39 { let m = Example39(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example39 {r.startObject();r.endObject();Example39()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample39(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example39>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample39(json: String): Array<Byte> {
    return Json2Message2Bytes<Example39>(json)
}

//@InteropV2[ArkTS]
public class A39 <: MessageLite & TypedMessage<A39> & JsonSerializable & JsonDeserializable<A39> {
    public let kind: RepeatedField<Int32/*Kind39*/>

    public init(
        kind!: Array<Int32/*Kind39*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind39*/>(kind)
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
    public static func fromBytes(src: BytesReader):A39 { let _x = A39(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A39 {
        var res = A39()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind39*/>>())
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
public func unpackA39(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A39>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA39(json: String): Array<Byte> {
    return Json2Message2Bytes<A39>(json)
}

//@InteropV2[ArkTS]
public class Person310 <: MessageLite & TypedMessage<Person310> & JsonSerializable & JsonDeserializable<Person310> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone310>
    public let socialAccounts: RepeatedMessage<SocialAccount310>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone310> = [],
        socialAccounts!: Array<SocialAccount310> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone310>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount310>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person310 { let _x = Person310(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person310 {
        var res = Person310()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone310>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount310>>())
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
public func unpackPerson310(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person310>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson310(json: String): Array<Byte> {
    return Json2Message2Bytes<Person310>(json)
}

//@InteropV2[ArkTS]
public class Phone310 <: MessageLite & TypedMessage<Phone310> & JsonSerializable & JsonDeserializable<Phone310> {
    private var p_phoneType: Int32/*PhoneType310*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType310*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType310*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone310 { let _x = Phone310(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone310 {
        var res = Phone310()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType310*/>()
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
public func unpackPhone310(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone310>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone310(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone310>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount310 <: MessageLite & TypedMessage<SocialAccount310> & JsonSerializable & JsonDeserializable<SocialAccount310> {
    private var account: SocialAccount310_Oneof_Account

    public init(
        account!: SocialAccount310_Oneof_Account = SocialAccount310_Oneof_Account.None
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
                case 1 => account = SocialAccount310_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount310_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount310 { let _x = SocialAccount310(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount310 {
        var res = SocialAccount310()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount310_Oneof_Account>()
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
public func unpackSocialAccount310(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount310>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount310(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount310>(json)
}

public enum SocialAccount310_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount310_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount310_Oneof_Account {
        var res = SocialAccount310_Oneof_Account.None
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

private type Example310_Kind310 = Int32
//@InteropV2[ArkTS] //enum value
private const Example310_Kind310__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example310 <: MessageLite & TypedMessage<Example310> & JsonSerializable & JsonDeserializable<Example310> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example310 { let m = Example310(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example310 {r.startObject();r.endObject();Example310()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample310(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example310>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample310(json: String): Array<Byte> {
    return Json2Message2Bytes<Example310>(json)
}

//@InteropV2[ArkTS]
public class A310 <: MessageLite & TypedMessage<A310> & JsonSerializable & JsonDeserializable<A310> {
    public let kind: RepeatedField<Int32/*Kind310*/>

    public init(
        kind!: Array<Int32/*Kind310*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind310*/>(kind)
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
    public static func fromBytes(src: BytesReader):A310 { let _x = A310(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A310 {
        var res = A310()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind310*/>>())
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
public func unpackA310(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A310>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA310(json: String): Array<Byte> {
    return Json2Message2Bytes<A310>(json)
}

private type PhoneType31 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType31__MOBILE310: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType31__HOME131: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType31__WORK231: Int32 = 2

private type Kind31 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind31__KA31: Int32 = 0

private type PhoneType32 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType32__MOBILE320: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType32__HOME132: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType32__WORK232: Int32 = 2

private type Kind32 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind32__KA32: Int32 = 0

private type PhoneType33 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType33__MOBILE330: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType33__HOME133: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType33__WORK233: Int32 = 2

private type Kind33 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind33__KA33: Int32 = 0

private type PhoneType34 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType34__MOBILE340: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType34__HOME134: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType34__WORK234: Int32 = 2

private type Kind34 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind34__KA34: Int32 = 0

private type PhoneType35 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType35__MOBILE350: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType35__HOME135: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType35__WORK235: Int32 = 2

private type Kind35 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind35__KA35: Int32 = 0

private type PhoneType36 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType36__MOBILE360: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType36__HOME136: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType36__WORK236: Int32 = 2

private type Kind36 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind36__KA36: Int32 = 0

private type PhoneType37 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType37__MOBILE370: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType37__HOME137: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType37__WORK237: Int32 = 2

private type Kind37 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind37__KA37: Int32 = 0

private type PhoneType38 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType38__MOBILE380: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType38__HOME138: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType38__WORK238: Int32 = 2

private type Kind38 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind38__KA38: Int32 = 0

private type PhoneType39 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType39__MOBILE390: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType39__HOME139: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType39__WORK239: Int32 = 2

private type Kind39 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind39__KA39: Int32 = 0

private type PhoneType310 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType310__MOBILE3100: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType310__HOME1310: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType310__WORK2310: Int32 = 2

private type Kind310 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind310__KA310: Int32 = 0
