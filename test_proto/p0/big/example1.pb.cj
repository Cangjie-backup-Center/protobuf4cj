package p0.big

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
////import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Person11 <: MessageLite & TypedMessage<Person11> & JsonSerializable & JsonDeserializable<Person11> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone11>
    public let socialAccounts: RepeatedMessage<SocialAccount11>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone11> = [],
        socialAccounts!: Array<SocialAccount11> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone11>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount11>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person11 { let _x = Person11(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person11 {
        var res = Person11()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone11>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount11>>())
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
public func unpackPerson11(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person11>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson11(json: String): Array<Byte> {
    return Json2Message2Bytes<Person11>(json)
}

//@InteropV2[ArkTS]
public class Phone11 <: MessageLite & TypedMessage<Phone11> & JsonSerializable & JsonDeserializable<Phone11> {
    private var p_phoneType: Int32/*PhoneType11*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType11*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType11*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone11 { let _x = Phone11(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone11 {
        var res = Phone11()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType11*/>()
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
public func unpackPhone11(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone11>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone11(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone11>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount11 <: MessageLite & TypedMessage<SocialAccount11> & JsonSerializable & JsonDeserializable<SocialAccount11> {
    private var account: SocialAccount11_Oneof_Account

    public init(
        account!: SocialAccount11_Oneof_Account = SocialAccount11_Oneof_Account.None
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
                case 1 => account = SocialAccount11_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount11_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount11 { let _x = SocialAccount11(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount11 {
        var res = SocialAccount11()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount11_Oneof_Account>()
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
public func unpackSocialAccount11(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount11>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount11(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount11>(json)
}

public enum SocialAccount11_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount11_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount11_Oneof_Account {
        var res = SocialAccount11_Oneof_Account.None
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

private type Example11_Kind11 = Int32
//@InteropV2[ArkTS] //enum value
private const Example11_Kind11__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example11 <: MessageLite & TypedMessage<Example11> & JsonSerializable & JsonDeserializable<Example11> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example11 { let m = Example11(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example11 {r.startObject();r.endObject();Example11()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample11(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example11>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample11(json: String): Array<Byte> {
    return Json2Message2Bytes<Example11>(json)
}

//@InteropV2[ArkTS]
public class A11 <: MessageLite & TypedMessage<A11> & JsonSerializable & JsonDeserializable<A11> {
    public let kind: RepeatedField<Int32/*Kind11*/>

    public init(
        kind!: Array<Int32/*Kind11*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind11*/>(kind)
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
    public static func fromBytes(src: BytesReader):A11 { let _x = A11(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A11 {
        var res = A11()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind11*/>>())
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
public func unpackA11(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A11>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA11(json: String): Array<Byte> {
    return Json2Message2Bytes<A11>(json)
}

//@InteropV2[ArkTS]
public class Person12 <: MessageLite & TypedMessage<Person12> & JsonSerializable & JsonDeserializable<Person12> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone12>
    public let socialAccounts: RepeatedMessage<SocialAccount12>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone12> = [],
        socialAccounts!: Array<SocialAccount12> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone12>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount12>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person12 { let _x = Person12(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person12 {
        var res = Person12()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone12>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount12>>())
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
public func unpackPerson12(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person12>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson12(json: String): Array<Byte> {
    return Json2Message2Bytes<Person12>(json)
}

//@InteropV2[ArkTS]
public class Phone12 <: MessageLite & TypedMessage<Phone12> & JsonSerializable & JsonDeserializable<Phone12> {
    private var p_phoneType: Int32/*PhoneType12*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType12*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType12*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone12 { let _x = Phone12(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone12 {
        var res = Phone12()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType12*/>()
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
public func unpackPhone12(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone12>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone12(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone12>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount12 <: MessageLite & TypedMessage<SocialAccount12> & JsonSerializable & JsonDeserializable<SocialAccount12> {
    private var account: SocialAccount12_Oneof_Account

    public init(
        account!: SocialAccount12_Oneof_Account = SocialAccount12_Oneof_Account.None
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
                case 1 => account = SocialAccount12_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount12_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount12 { let _x = SocialAccount12(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount12 {
        var res = SocialAccount12()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount12_Oneof_Account>()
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
public func unpackSocialAccount12(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount12>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount12(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount12>(json)
}

public enum SocialAccount12_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount12_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount12_Oneof_Account {
        var res = SocialAccount12_Oneof_Account.None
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

private type Example12_Kind12 = Int32
//@InteropV2[ArkTS] //enum value
private const Example12_Kind12__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example12 <: MessageLite & TypedMessage<Example12> & JsonSerializable & JsonDeserializable<Example12> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example12 { let m = Example12(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example12 {r.startObject();r.endObject();Example12()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample12(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example12>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample12(json: String): Array<Byte> {
    return Json2Message2Bytes<Example12>(json)
}

//@InteropV2[ArkTS]
public class A12 <: MessageLite & TypedMessage<A12> & JsonSerializable & JsonDeserializable<A12> {
    public let kind: RepeatedField<Int32/*Kind12*/>

    public init(
        kind!: Array<Int32/*Kind12*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind12*/>(kind)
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
    public static func fromBytes(src: BytesReader):A12 { let _x = A12(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A12 {
        var res = A12()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind12*/>>())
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
public func unpackA12(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A12>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA12(json: String): Array<Byte> {
    return Json2Message2Bytes<A12>(json)
}

//@InteropV2[ArkTS]
public class Person13 <: MessageLite & TypedMessage<Person13> & JsonSerializable & JsonDeserializable<Person13> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone13>
    public let socialAccounts: RepeatedMessage<SocialAccount13>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone13> = [],
        socialAccounts!: Array<SocialAccount13> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone13>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount13>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person13 { let _x = Person13(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person13 {
        var res = Person13()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone13>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount13>>())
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
public func unpackPerson13(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person13>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson13(json: String): Array<Byte> {
    return Json2Message2Bytes<Person13>(json)
}

//@InteropV2[ArkTS]
public class Phone13 <: MessageLite & TypedMessage<Phone13> & JsonSerializable & JsonDeserializable<Phone13> {
    private var p_phoneType: Int32/*PhoneType13*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType13*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType13*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone13 { let _x = Phone13(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone13 {
        var res = Phone13()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType13*/>()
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
public func unpackPhone13(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone13>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone13(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone13>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount13 <: MessageLite & TypedMessage<SocialAccount13> & JsonSerializable & JsonDeserializable<SocialAccount13> {
    private var account: SocialAccount13_Oneof_Account

    public init(
        account!: SocialAccount13_Oneof_Account = SocialAccount13_Oneof_Account.None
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
                case 1 => account = SocialAccount13_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount13_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount13 { let _x = SocialAccount13(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount13 {
        var res = SocialAccount13()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount13_Oneof_Account>()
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
public func unpackSocialAccount13(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount13>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount13(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount13>(json)
}

public enum SocialAccount13_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount13_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount13_Oneof_Account {
        var res = SocialAccount13_Oneof_Account.None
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

private type Example13_Kind13 = Int32
//@InteropV2[ArkTS] //enum value
private const Example13_Kind13__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example13 <: MessageLite & TypedMessage<Example13> & JsonSerializable & JsonDeserializable<Example13> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example13 { let m = Example13(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example13 {r.startObject();r.endObject();Example13()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample13(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example13>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample13(json: String): Array<Byte> {
    return Json2Message2Bytes<Example13>(json)
}

//@InteropV2[ArkTS]
public class A13 <: MessageLite & TypedMessage<A13> & JsonSerializable & JsonDeserializable<A13> {
    public let kind: RepeatedField<Int32/*Kind13*/>

    public init(
        kind!: Array<Int32/*Kind13*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind13*/>(kind)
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
    public static func fromBytes(src: BytesReader):A13 { let _x = A13(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A13 {
        var res = A13()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind13*/>>())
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
public func unpackA13(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A13>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA13(json: String): Array<Byte> {
    return Json2Message2Bytes<A13>(json)
}

//@InteropV2[ArkTS]
public class Person14 <: MessageLite & TypedMessage<Person14> & JsonSerializable & JsonDeserializable<Person14> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone14>
    public let socialAccounts: RepeatedMessage<SocialAccount14>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone14> = [],
        socialAccounts!: Array<SocialAccount14> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone14>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount14>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person14 { let _x = Person14(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person14 {
        var res = Person14()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone14>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount14>>())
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
public func unpackPerson14(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person14>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson14(json: String): Array<Byte> {
    return Json2Message2Bytes<Person14>(json)
}

//@InteropV2[ArkTS]
public class Phone14 <: MessageLite & TypedMessage<Phone14> & JsonSerializable & JsonDeserializable<Phone14> {
    private var p_phoneType: Int32/*PhoneType14*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType14*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType14*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone14 { let _x = Phone14(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone14 {
        var res = Phone14()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType14*/>()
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
public func unpackPhone14(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone14>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone14(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone14>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount14 <: MessageLite & TypedMessage<SocialAccount14> & JsonSerializable & JsonDeserializable<SocialAccount14> {
    private var account: SocialAccount14_Oneof_Account

    public init(
        account!: SocialAccount14_Oneof_Account = SocialAccount14_Oneof_Account.None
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
                case 1 => account = SocialAccount14_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount14_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount14 { let _x = SocialAccount14(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount14 {
        var res = SocialAccount14()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount14_Oneof_Account>()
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
public func unpackSocialAccount14(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount14>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount14(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount14>(json)
}

public enum SocialAccount14_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount14_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount14_Oneof_Account {
        var res = SocialAccount14_Oneof_Account.None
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

private type Example14_Kind14 = Int32
//@InteropV2[ArkTS] //enum value
private const Example14_Kind14__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example14 <: MessageLite & TypedMessage<Example14> & JsonSerializable & JsonDeserializable<Example14> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example14 { let m = Example14(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example14 {r.startObject();r.endObject();Example14()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample14(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example14>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample14(json: String): Array<Byte> {
    return Json2Message2Bytes<Example14>(json)
}

//@InteropV2[ArkTS]
public class A14 <: MessageLite & TypedMessage<A14> & JsonSerializable & JsonDeserializable<A14> {
    public let kind: RepeatedField<Int32/*Kind14*/>

    public init(
        kind!: Array<Int32/*Kind14*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind14*/>(kind)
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
    public static func fromBytes(src: BytesReader):A14 { let _x = A14(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A14 {
        var res = A14()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind14*/>>())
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
public func unpackA14(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A14>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA14(json: String): Array<Byte> {
    return Json2Message2Bytes<A14>(json)
}

//@InteropV2[ArkTS]
public class Person15 <: MessageLite & TypedMessage<Person15> & JsonSerializable & JsonDeserializable<Person15> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone15>
    public let socialAccounts: RepeatedMessage<SocialAccount15>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone15> = [],
        socialAccounts!: Array<SocialAccount15> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone15>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount15>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person15 { let _x = Person15(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person15 {
        var res = Person15()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone15>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount15>>())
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
public func unpackPerson15(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person15>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson15(json: String): Array<Byte> {
    return Json2Message2Bytes<Person15>(json)
}

//@InteropV2[ArkTS]
public class Phone15 <: MessageLite & TypedMessage<Phone15> & JsonSerializable & JsonDeserializable<Phone15> {
    private var p_phoneType: Int32/*PhoneType15*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType15*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType15*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone15 { let _x = Phone15(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone15 {
        var res = Phone15()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType15*/>()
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
public func unpackPhone15(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone15>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone15(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone15>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount15 <: MessageLite & TypedMessage<SocialAccount15> & JsonSerializable & JsonDeserializable<SocialAccount15> {
    private var account: SocialAccount15_Oneof_Account

    public init(
        account!: SocialAccount15_Oneof_Account = SocialAccount15_Oneof_Account.None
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
                case 1 => account = SocialAccount15_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount15_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount15 { let _x = SocialAccount15(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount15 {
        var res = SocialAccount15()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount15_Oneof_Account>()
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
public func unpackSocialAccount15(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount15>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount15(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount15>(json)
}

public enum SocialAccount15_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount15_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount15_Oneof_Account {
        var res = SocialAccount15_Oneof_Account.None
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

private type Example15_Kind15 = Int32
//@InteropV2[ArkTS] //enum value
private const Example15_Kind15__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example15 <: MessageLite & TypedMessage<Example15> & JsonSerializable & JsonDeserializable<Example15> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example15 { let m = Example15(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example15 {r.startObject();r.endObject();Example15()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample15(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example15>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample15(json: String): Array<Byte> {
    return Json2Message2Bytes<Example15>(json)
}

//@InteropV2[ArkTS]
public class A15 <: MessageLite & TypedMessage<A15> & JsonSerializable & JsonDeserializable<A15> {
    public let kind: RepeatedField<Int32/*Kind15*/>

    public init(
        kind!: Array<Int32/*Kind15*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind15*/>(kind)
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
    public static func fromBytes(src: BytesReader):A15 { let _x = A15(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A15 {
        var res = A15()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind15*/>>())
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
public func unpackA15(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A15>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA15(json: String): Array<Byte> {
    return Json2Message2Bytes<A15>(json)
}

//@InteropV2[ArkTS]
public class Person16 <: MessageLite & TypedMessage<Person16> & JsonSerializable & JsonDeserializable<Person16> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone16>
    public let socialAccounts: RepeatedMessage<SocialAccount16>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone16> = [],
        socialAccounts!: Array<SocialAccount16> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone16>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount16>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person16 { let _x = Person16(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person16 {
        var res = Person16()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone16>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount16>>())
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
public func unpackPerson16(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person16>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson16(json: String): Array<Byte> {
    return Json2Message2Bytes<Person16>(json)
}

//@InteropV2[ArkTS]
public class Phone16 <: MessageLite & TypedMessage<Phone16> & JsonSerializable & JsonDeserializable<Phone16> {
    private var p_phoneType: Int32/*PhoneType16*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType16*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType16*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone16 { let _x = Phone16(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone16 {
        var res = Phone16()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType16*/>()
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
public func unpackPhone16(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone16>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone16(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone16>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount16 <: MessageLite & TypedMessage<SocialAccount16> & JsonSerializable & JsonDeserializable<SocialAccount16> {
    private var account: SocialAccount16_Oneof_Account

    public init(
        account!: SocialAccount16_Oneof_Account = SocialAccount16_Oneof_Account.None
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
                case 1 => account = SocialAccount16_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount16_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount16 { let _x = SocialAccount16(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount16 {
        var res = SocialAccount16()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount16_Oneof_Account>()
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
public func unpackSocialAccount16(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount16>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount16(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount16>(json)
}

public enum SocialAccount16_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount16_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount16_Oneof_Account {
        var res = SocialAccount16_Oneof_Account.None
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

private type Example16_Kind16 = Int32
//@InteropV2[ArkTS] //enum value
private const Example16_Kind16__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example16 <: MessageLite & TypedMessage<Example16> & JsonSerializable & JsonDeserializable<Example16> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example16 { let m = Example16(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example16 {r.startObject();r.endObject();Example16()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample16(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example16>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample16(json: String): Array<Byte> {
    return Json2Message2Bytes<Example16>(json)
}

//@InteropV2[ArkTS]
public class A16 <: MessageLite & TypedMessage<A16> & JsonSerializable & JsonDeserializable<A16> {
    public let kind: RepeatedField<Int32/*Kind16*/>

    public init(
        kind!: Array<Int32/*Kind16*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind16*/>(kind)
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
    public static func fromBytes(src: BytesReader):A16 { let _x = A16(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A16 {
        var res = A16()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind16*/>>())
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
public func unpackA16(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A16>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA16(json: String): Array<Byte> {
    return Json2Message2Bytes<A16>(json)
}

//@InteropV2[ArkTS]
public class Person17 <: MessageLite & TypedMessage<Person17> & JsonSerializable & JsonDeserializable<Person17> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone17>
    public let socialAccounts: RepeatedMessage<SocialAccount17>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone17> = [],
        socialAccounts!: Array<SocialAccount17> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone17>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount17>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person17 { let _x = Person17(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person17 {
        var res = Person17()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone17>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount17>>())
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
public func unpackPerson17(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person17>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson17(json: String): Array<Byte> {
    return Json2Message2Bytes<Person17>(json)
}

//@InteropV2[ArkTS]
public class Phone17 <: MessageLite & TypedMessage<Phone17> & JsonSerializable & JsonDeserializable<Phone17> {
    private var p_phoneType: Int32/*PhoneType17*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType17*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType17*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone17 { let _x = Phone17(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone17 {
        var res = Phone17()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType17*/>()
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
public func unpackPhone17(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone17>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone17(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone17>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount17 <: MessageLite & TypedMessage<SocialAccount17> & JsonSerializable & JsonDeserializable<SocialAccount17> {
    private var account: SocialAccount17_Oneof_Account

    public init(
        account!: SocialAccount17_Oneof_Account = SocialAccount17_Oneof_Account.None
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
                case 1 => account = SocialAccount17_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount17_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount17 { let _x = SocialAccount17(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount17 {
        var res = SocialAccount17()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount17_Oneof_Account>()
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
public func unpackSocialAccount17(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount17>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount17(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount17>(json)
}

public enum SocialAccount17_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount17_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount17_Oneof_Account {
        var res = SocialAccount17_Oneof_Account.None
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

private type Example17_Kind17 = Int32
//@InteropV2[ArkTS] //enum value
private const Example17_Kind17__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example17 <: MessageLite & TypedMessage<Example17> & JsonSerializable & JsonDeserializable<Example17> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example17 { let m = Example17(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example17 {r.startObject();r.endObject();Example17()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample17(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example17>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample17(json: String): Array<Byte> {
    return Json2Message2Bytes<Example17>(json)
}

//@InteropV2[ArkTS]
public class A17 <: MessageLite & TypedMessage<A17> & JsonSerializable & JsonDeserializable<A17> {
    public let kind: RepeatedField<Int32/*Kind17*/>

    public init(
        kind!: Array<Int32/*Kind17*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind17*/>(kind)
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
    public static func fromBytes(src: BytesReader):A17 { let _x = A17(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A17 {
        var res = A17()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind17*/>>())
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
public func unpackA17(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A17>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA17(json: String): Array<Byte> {
    return Json2Message2Bytes<A17>(json)
}

//@InteropV2[ArkTS]
public class Person18 <: MessageLite & TypedMessage<Person18> & JsonSerializable & JsonDeserializable<Person18> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone18>
    public let socialAccounts: RepeatedMessage<SocialAccount18>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone18> = [],
        socialAccounts!: Array<SocialAccount18> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone18>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount18>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person18 { let _x = Person18(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person18 {
        var res = Person18()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone18>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount18>>())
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
public func unpackPerson18(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person18>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson18(json: String): Array<Byte> {
    return Json2Message2Bytes<Person18>(json)
}

//@InteropV2[ArkTS]
public class Phone18 <: MessageLite & TypedMessage<Phone18> & JsonSerializable & JsonDeserializable<Phone18> {
    private var p_phoneType: Int32/*PhoneType18*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType18*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType18*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone18 { let _x = Phone18(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone18 {
        var res = Phone18()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType18*/>()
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
public func unpackPhone18(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone18>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone18(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone18>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount18 <: MessageLite & TypedMessage<SocialAccount18> & JsonSerializable & JsonDeserializable<SocialAccount18> {
    private var account: SocialAccount18_Oneof_Account

    public init(
        account!: SocialAccount18_Oneof_Account = SocialAccount18_Oneof_Account.None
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
                case 1 => account = SocialAccount18_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount18_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount18 { let _x = SocialAccount18(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount18 {
        var res = SocialAccount18()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount18_Oneof_Account>()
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
public func unpackSocialAccount18(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount18>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount18(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount18>(json)
}

public enum SocialAccount18_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount18_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount18_Oneof_Account {
        var res = SocialAccount18_Oneof_Account.None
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

private type Example18_Kind18 = Int32
//@InteropV2[ArkTS] //enum value
private const Example18_Kind18__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example18 <: MessageLite & TypedMessage<Example18> & JsonSerializable & JsonDeserializable<Example18> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example18 { let m = Example18(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example18 {r.startObject();r.endObject();Example18()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample18(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example18>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample18(json: String): Array<Byte> {
    return Json2Message2Bytes<Example18>(json)
}

//@InteropV2[ArkTS]
public class A18 <: MessageLite & TypedMessage<A18> & JsonSerializable & JsonDeserializable<A18> {
    public let kind: RepeatedField<Int32/*Kind18*/>

    public init(
        kind!: Array<Int32/*Kind18*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind18*/>(kind)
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
    public static func fromBytes(src: BytesReader):A18 { let _x = A18(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A18 {
        var res = A18()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind18*/>>())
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
public func unpackA18(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A18>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA18(json: String): Array<Byte> {
    return Json2Message2Bytes<A18>(json)
}

//@InteropV2[ArkTS]
public class Person19 <: MessageLite & TypedMessage<Person19> & JsonSerializable & JsonDeserializable<Person19> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone19>
    public let socialAccounts: RepeatedMessage<SocialAccount19>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone19> = [],
        socialAccounts!: Array<SocialAccount19> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone19>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount19>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person19 { let _x = Person19(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person19 {
        var res = Person19()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone19>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount19>>())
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
public func unpackPerson19(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person19>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson19(json: String): Array<Byte> {
    return Json2Message2Bytes<Person19>(json)
}

//@InteropV2[ArkTS]
public class Phone19 <: MessageLite & TypedMessage<Phone19> & JsonSerializable & JsonDeserializable<Phone19> {
    private var p_phoneType: Int32/*PhoneType19*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType19*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType19*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone19 { let _x = Phone19(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone19 {
        var res = Phone19()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType19*/>()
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
public func unpackPhone19(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone19>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone19(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone19>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount19 <: MessageLite & TypedMessage<SocialAccount19> & JsonSerializable & JsonDeserializable<SocialAccount19> {
    private var account: SocialAccount19_Oneof_Account

    public init(
        account!: SocialAccount19_Oneof_Account = SocialAccount19_Oneof_Account.None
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
                case 1 => account = SocialAccount19_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount19_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount19 { let _x = SocialAccount19(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount19 {
        var res = SocialAccount19()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount19_Oneof_Account>()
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
public func unpackSocialAccount19(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount19>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount19(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount19>(json)
}

public enum SocialAccount19_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount19_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount19_Oneof_Account {
        var res = SocialAccount19_Oneof_Account.None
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

private type Example19_Kind19 = Int32
//@InteropV2[ArkTS] //enum value
private const Example19_Kind19__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example19 <: MessageLite & TypedMessage<Example19> & JsonSerializable & JsonDeserializable<Example19> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example19 { let m = Example19(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example19 {r.startObject();r.endObject();Example19()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample19(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example19>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample19(json: String): Array<Byte> {
    return Json2Message2Bytes<Example19>(json)
}

//@InteropV2[ArkTS]
public class A19 <: MessageLite & TypedMessage<A19> & JsonSerializable & JsonDeserializable<A19> {
    public let kind: RepeatedField<Int32/*Kind19*/>

    public init(
        kind!: Array<Int32/*Kind19*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind19*/>(kind)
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
    public static func fromBytes(src: BytesReader):A19 { let _x = A19(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A19 {
        var res = A19()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind19*/>>())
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
public func unpackA19(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A19>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA19(json: String): Array<Byte> {
    return Json2Message2Bytes<A19>(json)
}

//@InteropV2[ArkTS]
public class Person110 <: MessageLite & TypedMessage<Person110> & JsonSerializable & JsonDeserializable<Person110> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone110>
    public let socialAccounts: RepeatedMessage<SocialAccount110>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone110> = [],
        socialAccounts!: Array<SocialAccount110> = [],
        associates!: MapField<String, String> = MapField()
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone110>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount110>(socialAccounts)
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
    public static func fromBytes(src: BytesReader):Person110 { let _x = Person110(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Person110 {
        var res = Person110()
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
                            case 'phones'=>res.phones.appendAll(r.readValue<Array<Phone110>>())
                            case 'socialAccounts'=>res.socialAccounts.appendAll(r.readValue<Array<SocialAccount110>>())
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
public func unpackPerson110(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Person110>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPerson110(json: String): Array<Byte> {
    return Json2Message2Bytes<Person110>(json)
}

//@InteropV2[ArkTS]
public class Phone110 <: MessageLite & TypedMessage<Phone110> & JsonSerializable & JsonDeserializable<Phone110> {
    private var p_phoneType: Int32/*PhoneType110*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType110*/ = -1i32,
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

    public mut prop phoneType: Int32/*PhoneType110*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
    public static func fromBytes(src: BytesReader):Phone110 { let _x = Phone110(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Phone110 {
        var res = Phone110()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'phoneType'=>res.p_phoneType = r.readValue<Int32/*PhoneType110*/>()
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
public func unpackPhone110(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Phone110>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packPhone110(json: String): Array<Byte> {
    return Json2Message2Bytes<Phone110>(json)
}

//@InteropV2[ArkTS]
public class SocialAccount110 <: MessageLite & TypedMessage<SocialAccount110> & JsonSerializable & JsonDeserializable<SocialAccount110> {
    private var account: SocialAccount110_Oneof_Account

    public init(
        account!: SocialAccount110_Oneof_Account = SocialAccount110_Oneof_Account.None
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
                case 1 => account = SocialAccount110_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount110_Oneof_Account.WECHAT(src.parseString())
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
    public static func fromBytes(src: BytesReader):SocialAccount110 { let _x = SocialAccount110(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): SocialAccount110 {
        var res = SocialAccount110()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case'account' => res.account=r.readValue<SocialAccount110_Oneof_Account>()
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
public func unpackSocialAccount110(bytes: Array<Byte>): String {
    return Bytes2Message2Json<SocialAccount110>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packSocialAccount110(json: String): Array<Byte> {
    return Json2Message2Bytes<SocialAccount110>(json)
}

public enum SocialAccount110_Oneof_Account <: JsonSerializable & JsonDeserializable<SocialAccount110_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public static func fromJson(r: JsonReader): SocialAccount110_Oneof_Account {
        var res = SocialAccount110_Oneof_Account.None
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

private type Example110_Kind110 = Int32
//@InteropV2[ArkTS] //enum value
private const Example110_Kind110__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example110 <: MessageLite & TypedMessage<Example110> & JsonSerializable & JsonDeserializable<Example110> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example110 { let m = Example110(); m.unpack(src); m }
    public static func fromJson(r: JsonReader):Example110 {r.startObject();r.endObject();Example110()}
    public func toJson(w: JsonWriter):Unit {w.startObject();w.endObject()}
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample110(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example110>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample110(json: String): Array<Byte> {
    return Json2Message2Bytes<Example110>(json)
}

//@InteropV2[ArkTS]
public class A110 <: MessageLite & TypedMessage<A110> & JsonSerializable & JsonDeserializable<A110> {
    public let kind: RepeatedField<Int32/*Kind110*/>

    public init(
        kind!: Array<Int32/*Kind110*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind110*/>(kind)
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
    public static func fromBytes(src: BytesReader):A110 { let _x = A110(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): A110 {
        var res = A110()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'kind'=>res.kind.appendAll(r.readValue<Array<Int32/*Kind110*/>>())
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
public func unpackA110(bytes: Array<Byte>): String {
    return Bytes2Message2Json<A110>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packA110(json: String): Array<Byte> {
    return Json2Message2Bytes<A110>(json)
}

private type PhoneType11 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType11__MOBILE110: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType11__HOME111: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType11__WORK211: Int32 = 2

private type Kind11 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind11__KA11: Int32 = 0

private type PhoneType12 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType12__MOBILE120: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType12__HOME112: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType12__WORK212: Int32 = 2

private type Kind12 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind12__KA12: Int32 = 0

private type PhoneType13 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType13__MOBILE130: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType13__HOME113: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType13__WORK213: Int32 = 2

private type Kind13 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind13__KA13: Int32 = 0

private type PhoneType14 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType14__MOBILE140: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType14__HOME114: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType14__WORK214: Int32 = 2

private type Kind14 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind14__KA14: Int32 = 0

private type PhoneType15 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType15__MOBILE150: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType15__HOME115: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType15__WORK215: Int32 = 2

private type Kind15 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind15__KA15: Int32 = 0

private type PhoneType16 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType16__MOBILE160: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType16__HOME116: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType16__WORK216: Int32 = 2

private type Kind16 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind16__KA16: Int32 = 0

private type PhoneType17 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType17__MOBILE170: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType17__HOME117: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType17__WORK217: Int32 = 2

private type Kind17 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind17__KA17: Int32 = 0

private type PhoneType18 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType18__MOBILE180: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType18__HOME118: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType18__WORK218: Int32 = 2

private type Kind18 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind18__KA18: Int32 = 0

private type PhoneType19 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType19__MOBILE190: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType19__HOME119: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType19__WORK219: Int32 = 2

private type Kind19 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind19__KA19: Int32 = 0

private type PhoneType110 = Int32
//@InteropV2[ArkTS] //enum value
private const PhoneType110__MOBILE1100: Int32 = 0
//@InteropV2[ArkTS] //enum value
private const PhoneType110__HOME1110: Int32 = 1
//@InteropV2[ArkTS] //enum value
private const PhoneType110__WORK2110: Int32 = 2

private type Kind110 = Int32
//@InteropV2[ArkTS] //enum value
private const Kind110__KA110: Int32 = 0
