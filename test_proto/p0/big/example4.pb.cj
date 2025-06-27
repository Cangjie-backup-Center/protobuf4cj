package p0.big

import std.collection.*
import protobuf.*

public class Person41 <: MessageLite & TypedMessage<Person41> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone41>
    public let socialAccounts: RepeatedMessage<SocialAccount41>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone41> = [],
        socialAccounts!: Array<SocialAccount41> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone41>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount41>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person41): Person41 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person41 {
        return Person41().copyFrom(this)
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

    public static func empty() { Person41() }
    public static func fromBytes(src: BytesReader) { let _x = Person41(); _x.unpack(src); _x }
}

public class Phone41 <: MessageLite & TypedMessage<Phone41> {
    private var p_phoneType: PhoneType41
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType41 = PhoneType41.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType41 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType41.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone41): Phone41 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone41 {
        return Phone41().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType41.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone41() }
    public static func fromBytes(src: BytesReader) { let _x = Phone41(); _x.unpack(src); _x }
}

public class SocialAccount41 <: MessageLite & TypedMessage<SocialAccount41> {
    private var p_account: SocialAccount41_Oneof_Account

    public init(
        account!: SocialAccount41_Oneof_Account = SocialAccount41_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount41_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount41_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount41_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount41): SocialAccount41 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount41 {
        return SocialAccount41().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount41_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount41_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount41() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount41(); _x.unpack(src); _x }
}

public enum SocialAccount41_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount41_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example41_Kind41 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example41_Kind41 { A }

    public static func parse(value: Int32): Example41_Kind41 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example41_Kind41", value)
        }
    }
}

public class Example41 <: MessageLite & TypedMessage<Example41> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example41): Example41 { m_innerCopyFrom(src); return this }
    public func clone(): Example41 { return Example41().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example41() }
    public static func fromBytes(src: BytesReader) { let m = Example41(); m.unpack(src); m }
}

public class A41 <: MessageLite & TypedMessage<A41> {
    public let kind: RepeatedField<Kind41>

    public init(
        kind!: Array<Kind41> = []
    ) {
        this.kind = RepeatedField<Kind41>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A41): A41 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A41 {
        return A41().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind41.parse(_s.parseInt32())) } } else { s_add(kind, Kind41.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A41() }
    public static func fromBytes(src: BytesReader) { let _x = A41(); _x.unpack(src); _x }
}

public class Person42 <: MessageLite & TypedMessage<Person42> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone42>
    public let socialAccounts: RepeatedMessage<SocialAccount42>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone42> = [],
        socialAccounts!: Array<SocialAccount42> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone42>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount42>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person42): Person42 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person42 {
        return Person42().copyFrom(this)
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

    public static func empty() { Person42() }
    public static func fromBytes(src: BytesReader) { let _x = Person42(); _x.unpack(src); _x }
}

public class Phone42 <: MessageLite & TypedMessage<Phone42> {
    private var p_phoneType: PhoneType42
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType42 = PhoneType42.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType42 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType42.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone42): Phone42 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone42 {
        return Phone42().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType42.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone42() }
    public static func fromBytes(src: BytesReader) { let _x = Phone42(); _x.unpack(src); _x }
}

public class SocialAccount42 <: MessageLite & TypedMessage<SocialAccount42> {
    private var p_account: SocialAccount42_Oneof_Account

    public init(
        account!: SocialAccount42_Oneof_Account = SocialAccount42_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount42_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount42_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount42_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount42): SocialAccount42 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount42 {
        return SocialAccount42().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount42_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount42_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount42() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount42(); _x.unpack(src); _x }
}

public enum SocialAccount42_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount42_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example42_Kind42 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example42_Kind42 { A }

    public static func parse(value: Int32): Example42_Kind42 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example42_Kind42", value)
        }
    }
}

public class Example42 <: MessageLite & TypedMessage<Example42> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example42): Example42 { m_innerCopyFrom(src); return this }
    public func clone(): Example42 { return Example42().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example42() }
    public static func fromBytes(src: BytesReader) { let m = Example42(); m.unpack(src); m }
}

public class A42 <: MessageLite & TypedMessage<A42> {
    public let kind: RepeatedField<Kind42>

    public init(
        kind!: Array<Kind42> = []
    ) {
        this.kind = RepeatedField<Kind42>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A42): A42 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A42 {
        return A42().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind42.parse(_s.parseInt32())) } } else { s_add(kind, Kind42.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A42() }
    public static func fromBytes(src: BytesReader) { let _x = A42(); _x.unpack(src); _x }
}

public class Person43 <: MessageLite & TypedMessage<Person43> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone43>
    public let socialAccounts: RepeatedMessage<SocialAccount43>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone43> = [],
        socialAccounts!: Array<SocialAccount43> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone43>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount43>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person43): Person43 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person43 {
        return Person43().copyFrom(this)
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

    public static func empty() { Person43() }
    public static func fromBytes(src: BytesReader) { let _x = Person43(); _x.unpack(src); _x }
}

public class Phone43 <: MessageLite & TypedMessage<Phone43> {
    private var p_phoneType: PhoneType43
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType43 = PhoneType43.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType43 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType43.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone43): Phone43 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone43 {
        return Phone43().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType43.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone43() }
    public static func fromBytes(src: BytesReader) { let _x = Phone43(); _x.unpack(src); _x }
}

public class SocialAccount43 <: MessageLite & TypedMessage<SocialAccount43> {
    private var p_account: SocialAccount43_Oneof_Account

    public init(
        account!: SocialAccount43_Oneof_Account = SocialAccount43_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount43_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount43_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount43_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount43): SocialAccount43 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount43 {
        return SocialAccount43().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount43_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount43_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount43() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount43(); _x.unpack(src); _x }
}

public enum SocialAccount43_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount43_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example43_Kind43 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example43_Kind43 { A }

    public static func parse(value: Int32): Example43_Kind43 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example43_Kind43", value)
        }
    }
}

public class Example43 <: MessageLite & TypedMessage<Example43> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example43): Example43 { m_innerCopyFrom(src); return this }
    public func clone(): Example43 { return Example43().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example43() }
    public static func fromBytes(src: BytesReader) { let m = Example43(); m.unpack(src); m }
}

public class A43 <: MessageLite & TypedMessage<A43> {
    public let kind: RepeatedField<Kind43>

    public init(
        kind!: Array<Kind43> = []
    ) {
        this.kind = RepeatedField<Kind43>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A43): A43 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A43 {
        return A43().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind43.parse(_s.parseInt32())) } } else { s_add(kind, Kind43.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A43() }
    public static func fromBytes(src: BytesReader) { let _x = A43(); _x.unpack(src); _x }
}

public class Person44 <: MessageLite & TypedMessage<Person44> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone44>
    public let socialAccounts: RepeatedMessage<SocialAccount44>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone44> = [],
        socialAccounts!: Array<SocialAccount44> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone44>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount44>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person44): Person44 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person44 {
        return Person44().copyFrom(this)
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

    public static func empty() { Person44() }
    public static func fromBytes(src: BytesReader) { let _x = Person44(); _x.unpack(src); _x }
}

public class Phone44 <: MessageLite & TypedMessage<Phone44> {
    private var p_phoneType: PhoneType44
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType44 = PhoneType44.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType44 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType44.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone44): Phone44 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone44 {
        return Phone44().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType44.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone44() }
    public static func fromBytes(src: BytesReader) { let _x = Phone44(); _x.unpack(src); _x }
}

public class SocialAccount44 <: MessageLite & TypedMessage<SocialAccount44> {
    private var p_account: SocialAccount44_Oneof_Account

    public init(
        account!: SocialAccount44_Oneof_Account = SocialAccount44_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount44_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount44_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount44_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount44): SocialAccount44 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount44 {
        return SocialAccount44().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount44_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount44_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount44() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount44(); _x.unpack(src); _x }
}

public enum SocialAccount44_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount44_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example44_Kind44 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example44_Kind44 { A }

    public static func parse(value: Int32): Example44_Kind44 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example44_Kind44", value)
        }
    }
}

public class Example44 <: MessageLite & TypedMessage<Example44> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example44): Example44 { m_innerCopyFrom(src); return this }
    public func clone(): Example44 { return Example44().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example44() }
    public static func fromBytes(src: BytesReader) { let m = Example44(); m.unpack(src); m }
}

public class A44 <: MessageLite & TypedMessage<A44> {
    public let kind: RepeatedField<Kind44>

    public init(
        kind!: Array<Kind44> = []
    ) {
        this.kind = RepeatedField<Kind44>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A44): A44 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A44 {
        return A44().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind44.parse(_s.parseInt32())) } } else { s_add(kind, Kind44.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A44() }
    public static func fromBytes(src: BytesReader) { let _x = A44(); _x.unpack(src); _x }
}

public class Person45 <: MessageLite & TypedMessage<Person45> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone45>
    public let socialAccounts: RepeatedMessage<SocialAccount45>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone45> = [],
        socialAccounts!: Array<SocialAccount45> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone45>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount45>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person45): Person45 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person45 {
        return Person45().copyFrom(this)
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

    public static func empty() { Person45() }
    public static func fromBytes(src: BytesReader) { let _x = Person45(); _x.unpack(src); _x }
}

public class Phone45 <: MessageLite & TypedMessage<Phone45> {
    private var p_phoneType: PhoneType45
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType45 = PhoneType45.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType45 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType45.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone45): Phone45 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone45 {
        return Phone45().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType45.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone45() }
    public static func fromBytes(src: BytesReader) { let _x = Phone45(); _x.unpack(src); _x }
}

public class SocialAccount45 <: MessageLite & TypedMessage<SocialAccount45> {
    private var p_account: SocialAccount45_Oneof_Account

    public init(
        account!: SocialAccount45_Oneof_Account = SocialAccount45_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount45_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount45_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount45_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount45): SocialAccount45 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount45 {
        return SocialAccount45().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount45_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount45_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount45() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount45(); _x.unpack(src); _x }
}

public enum SocialAccount45_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount45_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example45_Kind45 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example45_Kind45 { A }

    public static func parse(value: Int32): Example45_Kind45 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example45_Kind45", value)
        }
    }
}

public class Example45 <: MessageLite & TypedMessage<Example45> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example45): Example45 { m_innerCopyFrom(src); return this }
    public func clone(): Example45 { return Example45().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example45() }
    public static func fromBytes(src: BytesReader) { let m = Example45(); m.unpack(src); m }
}

public class A45 <: MessageLite & TypedMessage<A45> {
    public let kind: RepeatedField<Kind45>

    public init(
        kind!: Array<Kind45> = []
    ) {
        this.kind = RepeatedField<Kind45>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A45): A45 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A45 {
        return A45().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind45.parse(_s.parseInt32())) } } else { s_add(kind, Kind45.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A45() }
    public static func fromBytes(src: BytesReader) { let _x = A45(); _x.unpack(src); _x }
}

public class Person46 <: MessageLite & TypedMessage<Person46> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone46>
    public let socialAccounts: RepeatedMessage<SocialAccount46>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone46> = [],
        socialAccounts!: Array<SocialAccount46> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone46>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount46>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person46): Person46 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person46 {
        return Person46().copyFrom(this)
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

    public static func empty() { Person46() }
    public static func fromBytes(src: BytesReader) { let _x = Person46(); _x.unpack(src); _x }
}

public class Phone46 <: MessageLite & TypedMessage<Phone46> {
    private var p_phoneType: PhoneType46
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType46 = PhoneType46.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType46 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType46.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone46): Phone46 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone46 {
        return Phone46().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType46.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone46() }
    public static func fromBytes(src: BytesReader) { let _x = Phone46(); _x.unpack(src); _x }
}

public class SocialAccount46 <: MessageLite & TypedMessage<SocialAccount46> {
    private var p_account: SocialAccount46_Oneof_Account

    public init(
        account!: SocialAccount46_Oneof_Account = SocialAccount46_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount46_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount46_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount46_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount46): SocialAccount46 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount46 {
        return SocialAccount46().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount46_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount46_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount46() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount46(); _x.unpack(src); _x }
}

public enum SocialAccount46_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount46_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example46_Kind46 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example46_Kind46 { A }

    public static func parse(value: Int32): Example46_Kind46 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example46_Kind46", value)
        }
    }
}

public class Example46 <: MessageLite & TypedMessage<Example46> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example46): Example46 { m_innerCopyFrom(src); return this }
    public func clone(): Example46 { return Example46().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example46() }
    public static func fromBytes(src: BytesReader) { let m = Example46(); m.unpack(src); m }
}

public class A46 <: MessageLite & TypedMessage<A46> {
    public let kind: RepeatedField<Kind46>

    public init(
        kind!: Array<Kind46> = []
    ) {
        this.kind = RepeatedField<Kind46>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A46): A46 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A46 {
        return A46().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind46.parse(_s.parseInt32())) } } else { s_add(kind, Kind46.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A46() }
    public static func fromBytes(src: BytesReader) { let _x = A46(); _x.unpack(src); _x }
}

public class Person47 <: MessageLite & TypedMessage<Person47> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone47>
    public let socialAccounts: RepeatedMessage<SocialAccount47>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone47> = [],
        socialAccounts!: Array<SocialAccount47> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone47>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount47>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person47): Person47 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person47 {
        return Person47().copyFrom(this)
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

    public static func empty() { Person47() }
    public static func fromBytes(src: BytesReader) { let _x = Person47(); _x.unpack(src); _x }
}

public class Phone47 <: MessageLite & TypedMessage<Phone47> {
    private var p_phoneType: PhoneType47
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType47 = PhoneType47.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType47 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType47.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone47): Phone47 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone47 {
        return Phone47().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType47.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone47() }
    public static func fromBytes(src: BytesReader) { let _x = Phone47(); _x.unpack(src); _x }
}

public class SocialAccount47 <: MessageLite & TypedMessage<SocialAccount47> {
    private var p_account: SocialAccount47_Oneof_Account

    public init(
        account!: SocialAccount47_Oneof_Account = SocialAccount47_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount47_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount47_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount47_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount47): SocialAccount47 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount47 {
        return SocialAccount47().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount47_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount47_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount47() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount47(); _x.unpack(src); _x }
}

public enum SocialAccount47_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount47_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example47_Kind47 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example47_Kind47 { A }

    public static func parse(value: Int32): Example47_Kind47 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example47_Kind47", value)
        }
    }
}

public class Example47 <: MessageLite & TypedMessage<Example47> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example47): Example47 { m_innerCopyFrom(src); return this }
    public func clone(): Example47 { return Example47().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example47() }
    public static func fromBytes(src: BytesReader) { let m = Example47(); m.unpack(src); m }
}

public class A47 <: MessageLite & TypedMessage<A47> {
    public let kind: RepeatedField<Kind47>

    public init(
        kind!: Array<Kind47> = []
    ) {
        this.kind = RepeatedField<Kind47>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A47): A47 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A47 {
        return A47().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind47.parse(_s.parseInt32())) } } else { s_add(kind, Kind47.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A47() }
    public static func fromBytes(src: BytesReader) { let _x = A47(); _x.unpack(src); _x }
}

public class Person48 <: MessageLite & TypedMessage<Person48> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone48>
    public let socialAccounts: RepeatedMessage<SocialAccount48>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone48> = [],
        socialAccounts!: Array<SocialAccount48> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone48>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount48>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person48): Person48 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person48 {
        return Person48().copyFrom(this)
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

    public static func empty() { Person48() }
    public static func fromBytes(src: BytesReader) { let _x = Person48(); _x.unpack(src); _x }
}

public class Phone48 <: MessageLite & TypedMessage<Phone48> {
    private var p_phoneType: PhoneType48
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType48 = PhoneType48.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType48 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType48.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone48): Phone48 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone48 {
        return Phone48().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType48.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone48() }
    public static func fromBytes(src: BytesReader) { let _x = Phone48(); _x.unpack(src); _x }
}

public class SocialAccount48 <: MessageLite & TypedMessage<SocialAccount48> {
    private var p_account: SocialAccount48_Oneof_Account

    public init(
        account!: SocialAccount48_Oneof_Account = SocialAccount48_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount48_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount48_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount48_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount48): SocialAccount48 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount48 {
        return SocialAccount48().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount48_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount48_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount48() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount48(); _x.unpack(src); _x }
}

public enum SocialAccount48_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount48_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example48_Kind48 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example48_Kind48 { A }

    public static func parse(value: Int32): Example48_Kind48 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example48_Kind48", value)
        }
    }
}

public class Example48 <: MessageLite & TypedMessage<Example48> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example48): Example48 { m_innerCopyFrom(src); return this }
    public func clone(): Example48 { return Example48().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example48() }
    public static func fromBytes(src: BytesReader) { let m = Example48(); m.unpack(src); m }
}

public class A48 <: MessageLite & TypedMessage<A48> {
    public let kind: RepeatedField<Kind48>

    public init(
        kind!: Array<Kind48> = []
    ) {
        this.kind = RepeatedField<Kind48>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A48): A48 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A48 {
        return A48().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind48.parse(_s.parseInt32())) } } else { s_add(kind, Kind48.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A48() }
    public static func fromBytes(src: BytesReader) { let _x = A48(); _x.unpack(src); _x }
}

public class Person49 <: MessageLite & TypedMessage<Person49> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone49>
    public let socialAccounts: RepeatedMessage<SocialAccount49>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone49> = [],
        socialAccounts!: Array<SocialAccount49> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone49>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount49>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person49): Person49 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person49 {
        return Person49().copyFrom(this)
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

    public static func empty() { Person49() }
    public static func fromBytes(src: BytesReader) { let _x = Person49(); _x.unpack(src); _x }
}

public class Phone49 <: MessageLite & TypedMessage<Phone49> {
    private var p_phoneType: PhoneType49
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType49 = PhoneType49.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType49 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType49.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone49): Phone49 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone49 {
        return Phone49().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType49.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone49() }
    public static func fromBytes(src: BytesReader) { let _x = Phone49(); _x.unpack(src); _x }
}

public class SocialAccount49 <: MessageLite & TypedMessage<SocialAccount49> {
    private var p_account: SocialAccount49_Oneof_Account

    public init(
        account!: SocialAccount49_Oneof_Account = SocialAccount49_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount49_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount49_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount49_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount49): SocialAccount49 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount49 {
        return SocialAccount49().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount49_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount49_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount49() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount49(); _x.unpack(src); _x }
}

public enum SocialAccount49_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount49_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example49_Kind49 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example49_Kind49 { A }

    public static func parse(value: Int32): Example49_Kind49 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example49_Kind49", value)
        }
    }
}

public class Example49 <: MessageLite & TypedMessage<Example49> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example49): Example49 { m_innerCopyFrom(src); return this }
    public func clone(): Example49 { return Example49().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example49() }
    public static func fromBytes(src: BytesReader) { let m = Example49(); m.unpack(src); m }
}

public class A49 <: MessageLite & TypedMessage<A49> {
    public let kind: RepeatedField<Kind49>

    public init(
        kind!: Array<Kind49> = []
    ) {
        this.kind = RepeatedField<Kind49>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A49): A49 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A49 {
        return A49().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind49.parse(_s.parseInt32())) } } else { s_add(kind, Kind49.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A49() }
    public static func fromBytes(src: BytesReader) { let _x = A49(); _x.unpack(src); _x }
}

public class Person410 <: MessageLite & TypedMessage<Person410> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone410>
    public let socialAccounts: RepeatedMessage<SocialAccount410>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone410> = [],
        socialAccounts!: Array<SocialAccount410> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone410>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount410>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    private func m_init() {
        m_init(phones)
        m_init(socialAccounts)
        m_init(associates)
        m_innerInit()
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; markDirty() } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; markDirty() } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; markDirty() } }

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

    protected func m_clear(): Unit {
        p_name = ""
        p_id = 0
        p_email = ""
        phones.clear()
        socialAccounts.clear()
        associates.clear()
    }

    public func copyFrom(src: Person410): Person410 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person410 {
        return Person410().copyFrom(this)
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

    public static func empty() { Person410() }
    public static func fromBytes(src: BytesReader) { let _x = Person410(); _x.unpack(src); _x }
}

public class Phone410 <: MessageLite & TypedMessage<Phone410> {
    private var p_phoneType: PhoneType410
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType410 = PhoneType410.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType410 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + sintSize(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType410.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone410): Phone410 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone410 {
        return Phone410().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType410.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType.isEmpty()) { outappend(8); out.packVarint(p_phoneType.value()) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone410() }
    public static func fromBytes(src: BytesReader) { let _x = Phone410(); _x.unpack(src); _x }
}

public class SocialAccount410 <: MessageLite & TypedMessage<SocialAccount410> {
    private var p_account: SocialAccount410_Oneof_Account

    public init(
        account!: SocialAccount410_Oneof_Account = SocialAccount410_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount410_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount410_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount410_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public func copyFrom(src: SocialAccount410): SocialAccount410 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount410 {
        return SocialAccount410().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount410_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount410_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount410() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount410(); _x.unpack(src); _x }
}

public enum SocialAccount410_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount410_Oneof_Account {
        match (this) {
            case _ => this
        }
    }

    public func mutableData(): ?MessageLite {
        match (this) {
            case _ => Option<MessageLite>.None
        }
    }

    public func isEmpty(): Bool {
        match (this) {
            case None => true
            case _ => false
        }
    }

    public func which() {
        match (this) {
            case QQ(_) => "qq"
            case WECHAT(_) => "wechat"
            case None => ""
        }
    }
}

public enum Example410_Kind410 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example410_Kind410 { A }

    public static func parse(value: Int32): Example410_Kind410 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example410_Kind410", value)
        }
    }
}

public class Example410 <: MessageLite & TypedMessage<Example410> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example410): Example410 { m_innerCopyFrom(src); return this }
    public func clone(): Example410 { return Example410().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example410() }
    public static func fromBytes(src: BytesReader) { let m = Example410(); m.unpack(src); m }
}

public class A410 <: MessageLite & TypedMessage<A410> {
    public let kind: RepeatedField<Kind410>

    public init(
        kind!: Array<Kind410> = []
    ) {
        this.kind = RepeatedField<Kind410>(kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public func copyFrom(src: A410): A410 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A410 {
        return A410().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind410.parse(_s.parseInt32())) } } else { s_add(kind, Kind410.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i.value()) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i.value()) } }
        m_unknown(out)
    }

    public static func empty() { A410() }
    public static func fromBytes(src: BytesReader) { let _x = A410(); _x.unpack(src); _x }
}

public enum PhoneType41 {
    MOBILE410 | HOME141 | WORK241

    public func value(): Int32 {
        match(this) {
            case MOBILE410 => 0
            case HOME141 => 1
            case WORK241 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE410 => true case _ => false } }

    public static func empty(): PhoneType41 { MOBILE410 }

    public static func parse(value: Int32): PhoneType41 {
        match(value) {
            case 0 => MOBILE410
            case 1 => HOME141
            case 2 => WORK241
            case _ => throw InvalidEnumValueException("PhoneType41", value)
        }
    }
}

public enum Kind41 {
    KA41

    public func value(): Int32 {
        match(this) {
            case KA41 => 0
        }
    }

    public func isEmpty() { match (this) { case KA41 => true case _ => false } }

    public static func empty(): Kind41 { KA41 }

    public static func parse(value: Int32): Kind41 {
        match(value) {
            case 0 => KA41
            case _ => throw InvalidEnumValueException("Kind41", value)
        }
    }
}

public enum PhoneType42 {
    MOBILE420 | HOME142 | WORK242

    public func value(): Int32 {
        match(this) {
            case MOBILE420 => 0
            case HOME142 => 1
            case WORK242 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE420 => true case _ => false } }

    public static func empty(): PhoneType42 { MOBILE420 }

    public static func parse(value: Int32): PhoneType42 {
        match(value) {
            case 0 => MOBILE420
            case 1 => HOME142
            case 2 => WORK242
            case _ => throw InvalidEnumValueException("PhoneType42", value)
        }
    }
}

public enum Kind42 {
    KA42

    public func value(): Int32 {
        match(this) {
            case KA42 => 0
        }
    }

    public func isEmpty() { match (this) { case KA42 => true case _ => false } }

    public static func empty(): Kind42 { KA42 }

    public static func parse(value: Int32): Kind42 {
        match(value) {
            case 0 => KA42
            case _ => throw InvalidEnumValueException("Kind42", value)
        }
    }
}

public enum PhoneType43 {
    MOBILE430 | HOME143 | WORK243

    public func value(): Int32 {
        match(this) {
            case MOBILE430 => 0
            case HOME143 => 1
            case WORK243 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE430 => true case _ => false } }

    public static func empty(): PhoneType43 { MOBILE430 }

    public static func parse(value: Int32): PhoneType43 {
        match(value) {
            case 0 => MOBILE430
            case 1 => HOME143
            case 2 => WORK243
            case _ => throw InvalidEnumValueException("PhoneType43", value)
        }
    }
}

public enum Kind43 {
    KA43

    public func value(): Int32 {
        match(this) {
            case KA43 => 0
        }
    }

    public func isEmpty() { match (this) { case KA43 => true case _ => false } }

    public static func empty(): Kind43 { KA43 }

    public static func parse(value: Int32): Kind43 {
        match(value) {
            case 0 => KA43
            case _ => throw InvalidEnumValueException("Kind43", value)
        }
    }
}

public enum PhoneType44 {
    MOBILE440 | HOME144 | WORK244

    public func value(): Int32 {
        match(this) {
            case MOBILE440 => 0
            case HOME144 => 1
            case WORK244 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE440 => true case _ => false } }

    public static func empty(): PhoneType44 { MOBILE440 }

    public static func parse(value: Int32): PhoneType44 {
        match(value) {
            case 0 => MOBILE440
            case 1 => HOME144
            case 2 => WORK244
            case _ => throw InvalidEnumValueException("PhoneType44", value)
        }
    }
}

public enum Kind44 {
    KA44

    public func value(): Int32 {
        match(this) {
            case KA44 => 0
        }
    }

    public func isEmpty() { match (this) { case KA44 => true case _ => false } }

    public static func empty(): Kind44 { KA44 }

    public static func parse(value: Int32): Kind44 {
        match(value) {
            case 0 => KA44
            case _ => throw InvalidEnumValueException("Kind44", value)
        }
    }
}

public enum PhoneType45 {
    MOBILE450 | HOME145 | WORK245

    public func value(): Int32 {
        match(this) {
            case MOBILE450 => 0
            case HOME145 => 1
            case WORK245 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE450 => true case _ => false } }

    public static func empty(): PhoneType45 { MOBILE450 }

    public static func parse(value: Int32): PhoneType45 {
        match(value) {
            case 0 => MOBILE450
            case 1 => HOME145
            case 2 => WORK245
            case _ => throw InvalidEnumValueException("PhoneType45", value)
        }
    }
}

public enum Kind45 {
    KA45

    public func value(): Int32 {
        match(this) {
            case KA45 => 0
        }
    }

    public func isEmpty() { match (this) { case KA45 => true case _ => false } }

    public static func empty(): Kind45 { KA45 }

    public static func parse(value: Int32): Kind45 {
        match(value) {
            case 0 => KA45
            case _ => throw InvalidEnumValueException("Kind45", value)
        }
    }
}

public enum PhoneType46 {
    MOBILE460 | HOME146 | WORK246

    public func value(): Int32 {
        match(this) {
            case MOBILE460 => 0
            case HOME146 => 1
            case WORK246 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE460 => true case _ => false } }

    public static func empty(): PhoneType46 { MOBILE460 }

    public static func parse(value: Int32): PhoneType46 {
        match(value) {
            case 0 => MOBILE460
            case 1 => HOME146
            case 2 => WORK246
            case _ => throw InvalidEnumValueException("PhoneType46", value)
        }
    }
}

public enum Kind46 {
    KA46

    public func value(): Int32 {
        match(this) {
            case KA46 => 0
        }
    }

    public func isEmpty() { match (this) { case KA46 => true case _ => false } }

    public static func empty(): Kind46 { KA46 }

    public static func parse(value: Int32): Kind46 {
        match(value) {
            case 0 => KA46
            case _ => throw InvalidEnumValueException("Kind46", value)
        }
    }
}

public enum PhoneType47 {
    MOBILE470 | HOME147 | WORK247

    public func value(): Int32 {
        match(this) {
            case MOBILE470 => 0
            case HOME147 => 1
            case WORK247 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE470 => true case _ => false } }

    public static func empty(): PhoneType47 { MOBILE470 }

    public static func parse(value: Int32): PhoneType47 {
        match(value) {
            case 0 => MOBILE470
            case 1 => HOME147
            case 2 => WORK247
            case _ => throw InvalidEnumValueException("PhoneType47", value)
        }
    }
}

public enum Kind47 {
    KA47

    public func value(): Int32 {
        match(this) {
            case KA47 => 0
        }
    }

    public func isEmpty() { match (this) { case KA47 => true case _ => false } }

    public static func empty(): Kind47 { KA47 }

    public static func parse(value: Int32): Kind47 {
        match(value) {
            case 0 => KA47
            case _ => throw InvalidEnumValueException("Kind47", value)
        }
    }
}

public enum PhoneType48 {
    MOBILE480 | HOME148 | WORK248

    public func value(): Int32 {
        match(this) {
            case MOBILE480 => 0
            case HOME148 => 1
            case WORK248 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE480 => true case _ => false } }

    public static func empty(): PhoneType48 { MOBILE480 }

    public static func parse(value: Int32): PhoneType48 {
        match(value) {
            case 0 => MOBILE480
            case 1 => HOME148
            case 2 => WORK248
            case _ => throw InvalidEnumValueException("PhoneType48", value)
        }
    }
}

public enum Kind48 {
    KA48

    public func value(): Int32 {
        match(this) {
            case KA48 => 0
        }
    }

    public func isEmpty() { match (this) { case KA48 => true case _ => false } }

    public static func empty(): Kind48 { KA48 }

    public static func parse(value: Int32): Kind48 {
        match(value) {
            case 0 => KA48
            case _ => throw InvalidEnumValueException("Kind48", value)
        }
    }
}

public enum PhoneType49 {
    MOBILE490 | HOME149 | WORK249

    public func value(): Int32 {
        match(this) {
            case MOBILE490 => 0
            case HOME149 => 1
            case WORK249 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE490 => true case _ => false } }

    public static func empty(): PhoneType49 { MOBILE490 }

    public static func parse(value: Int32): PhoneType49 {
        match(value) {
            case 0 => MOBILE490
            case 1 => HOME149
            case 2 => WORK249
            case _ => throw InvalidEnumValueException("PhoneType49", value)
        }
    }
}

public enum Kind49 {
    KA49

    public func value(): Int32 {
        match(this) {
            case KA49 => 0
        }
    }

    public func isEmpty() { match (this) { case KA49 => true case _ => false } }

    public static func empty(): Kind49 { KA49 }

    public static func parse(value: Int32): Kind49 {
        match(value) {
            case 0 => KA49
            case _ => throw InvalidEnumValueException("Kind49", value)
        }
    }
}

public enum PhoneType410 {
    MOBILE4100 | HOME1410 | WORK2410

    public func value(): Int32 {
        match(this) {
            case MOBILE4100 => 0
            case HOME1410 => 1
            case WORK2410 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE4100 => true case _ => false } }

    public static func empty(): PhoneType410 { MOBILE4100 }

    public static func parse(value: Int32): PhoneType410 {
        match(value) {
            case 0 => MOBILE4100
            case 1 => HOME1410
            case 2 => WORK2410
            case _ => throw InvalidEnumValueException("PhoneType410", value)
        }
    }
}

public enum Kind410 {
    KA410

    public func value(): Int32 {
        match(this) {
            case KA410 => 0
        }
    }

    public func isEmpty() { match (this) { case KA410 => true case _ => false } }

    public static func empty(): Kind410 { KA410 }

    public static func parse(value: Int32): Kind410 {
        match(value) {
            case 0 => KA410
            case _ => throw InvalidEnumValueException("Kind410", value)
        }
    }
}
