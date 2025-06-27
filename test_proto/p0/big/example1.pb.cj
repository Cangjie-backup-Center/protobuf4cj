package p0.big

import std.collection.*
import protobuf.*

public class Person11 <: MessageLite & TypedMessage<Person11> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone11>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount11>(socialAccounts)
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

    public func copyFrom(src: Person11): Person11 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person11 {
        return Person11().copyFrom(this)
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

    public static func empty() { Person11() }
    public static func fromBytes(src: BytesReader) { let _x = Person11(); _x.unpack(src); _x }
}

public class Phone11 <: MessageLite & TypedMessage<Phone11> {
    private var p_phoneType: PhoneType11
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType11 = PhoneType11.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType11 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType11.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone11): Phone11 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone11 {
        return Phone11().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType11.parse(src.parseInt32())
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

    public static func empty() { Phone11() }
    public static func fromBytes(src: BytesReader) { let _x = Phone11(); _x.unpack(src); _x }
}

public class SocialAccount11 <: MessageLite & TypedMessage<SocialAccount11> {
    private var p_account: SocialAccount11_Oneof_Account

    public init(
        account!: SocialAccount11_Oneof_Account = SocialAccount11_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount11_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount11_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount11_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount11): SocialAccount11 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount11 {
        return SocialAccount11().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount11() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount11(); _x.unpack(src); _x }
}

public enum SocialAccount11_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount11_Oneof_Account {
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

public enum Example11_Kind11 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example11_Kind11 { A }

    public static func parse(value: Int32): Example11_Kind11 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example11_Kind11", value)
        }
    }
}

public class Example11 <: MessageLite & TypedMessage<Example11> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example11): Example11 { m_innerCopyFrom(src); return this }
    public func clone(): Example11 { return Example11().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example11() }
    public static func fromBytes(src: BytesReader) { let m = Example11(); m.unpack(src); m }
}

public class A11 <: MessageLite & TypedMessage<A11> {
    public let kind: RepeatedField<Kind11>

    public init(
        kind!: Array<Kind11> = []
    ) {
        this.kind = RepeatedField<Kind11>(kind)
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

    public func copyFrom(src: A11): A11 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A11 {
        return A11().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind11.parse(_s.parseInt32())) } } else { s_add(kind, Kind11.parse(src.parseInt32())) }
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

    public static func empty() { A11() }
    public static func fromBytes(src: BytesReader) { let _x = A11(); _x.unpack(src); _x }
}

public class Person12 <: MessageLite & TypedMessage<Person12> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone12>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount12>(socialAccounts)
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

    public func copyFrom(src: Person12): Person12 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person12 {
        return Person12().copyFrom(this)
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

    public static func empty() { Person12() }
    public static func fromBytes(src: BytesReader) { let _x = Person12(); _x.unpack(src); _x }
}

public class Phone12 <: MessageLite & TypedMessage<Phone12> {
    private var p_phoneType: PhoneType12
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType12 = PhoneType12.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType12 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType12.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone12): Phone12 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone12 {
        return Phone12().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType12.parse(src.parseInt32())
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

    public static func empty() { Phone12() }
    public static func fromBytes(src: BytesReader) { let _x = Phone12(); _x.unpack(src); _x }
}

public class SocialAccount12 <: MessageLite & TypedMessage<SocialAccount12> {
    private var p_account: SocialAccount12_Oneof_Account

    public init(
        account!: SocialAccount12_Oneof_Account = SocialAccount12_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount12_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount12_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount12_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount12): SocialAccount12 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount12 {
        return SocialAccount12().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount12() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount12(); _x.unpack(src); _x }
}

public enum SocialAccount12_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount12_Oneof_Account {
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

public enum Example12_Kind12 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example12_Kind12 { A }

    public static func parse(value: Int32): Example12_Kind12 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example12_Kind12", value)
        }
    }
}

public class Example12 <: MessageLite & TypedMessage<Example12> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example12): Example12 { m_innerCopyFrom(src); return this }
    public func clone(): Example12 { return Example12().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example12() }
    public static func fromBytes(src: BytesReader) { let m = Example12(); m.unpack(src); m }
}

public class A12 <: MessageLite & TypedMessage<A12> {
    public let kind: RepeatedField<Kind12>

    public init(
        kind!: Array<Kind12> = []
    ) {
        this.kind = RepeatedField<Kind12>(kind)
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

    public func copyFrom(src: A12): A12 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A12 {
        return A12().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind12.parse(_s.parseInt32())) } } else { s_add(kind, Kind12.parse(src.parseInt32())) }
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

    public static func empty() { A12() }
    public static func fromBytes(src: BytesReader) { let _x = A12(); _x.unpack(src); _x }
}

public class Person13 <: MessageLite & TypedMessage<Person13> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone13>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount13>(socialAccounts)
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

    public func copyFrom(src: Person13): Person13 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person13 {
        return Person13().copyFrom(this)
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

    public static func empty() { Person13() }
    public static func fromBytes(src: BytesReader) { let _x = Person13(); _x.unpack(src); _x }
}

public class Phone13 <: MessageLite & TypedMessage<Phone13> {
    private var p_phoneType: PhoneType13
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType13 = PhoneType13.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType13 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType13.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone13): Phone13 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone13 {
        return Phone13().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType13.parse(src.parseInt32())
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

    public static func empty() { Phone13() }
    public static func fromBytes(src: BytesReader) { let _x = Phone13(); _x.unpack(src); _x }
}

public class SocialAccount13 <: MessageLite & TypedMessage<SocialAccount13> {
    private var p_account: SocialAccount13_Oneof_Account

    public init(
        account!: SocialAccount13_Oneof_Account = SocialAccount13_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount13_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount13_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount13_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount13): SocialAccount13 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount13 {
        return SocialAccount13().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount13() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount13(); _x.unpack(src); _x }
}

public enum SocialAccount13_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount13_Oneof_Account {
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

public enum Example13_Kind13 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example13_Kind13 { A }

    public static func parse(value: Int32): Example13_Kind13 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example13_Kind13", value)
        }
    }
}

public class Example13 <: MessageLite & TypedMessage<Example13> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example13): Example13 { m_innerCopyFrom(src); return this }
    public func clone(): Example13 { return Example13().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example13() }
    public static func fromBytes(src: BytesReader) { let m = Example13(); m.unpack(src); m }
}

public class A13 <: MessageLite & TypedMessage<A13> {
    public let kind: RepeatedField<Kind13>

    public init(
        kind!: Array<Kind13> = []
    ) {
        this.kind = RepeatedField<Kind13>(kind)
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

    public func copyFrom(src: A13): A13 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A13 {
        return A13().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind13.parse(_s.parseInt32())) } } else { s_add(kind, Kind13.parse(src.parseInt32())) }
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

    public static func empty() { A13() }
    public static func fromBytes(src: BytesReader) { let _x = A13(); _x.unpack(src); _x }
}

public class Person14 <: MessageLite & TypedMessage<Person14> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone14>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount14>(socialAccounts)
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

    public func copyFrom(src: Person14): Person14 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person14 {
        return Person14().copyFrom(this)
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

    public static func empty() { Person14() }
    public static func fromBytes(src: BytesReader) { let _x = Person14(); _x.unpack(src); _x }
}

public class Phone14 <: MessageLite & TypedMessage<Phone14> {
    private var p_phoneType: PhoneType14
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType14 = PhoneType14.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType14 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType14.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone14): Phone14 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone14 {
        return Phone14().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType14.parse(src.parseInt32())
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

    public static func empty() { Phone14() }
    public static func fromBytes(src: BytesReader) { let _x = Phone14(); _x.unpack(src); _x }
}

public class SocialAccount14 <: MessageLite & TypedMessage<SocialAccount14> {
    private var p_account: SocialAccount14_Oneof_Account

    public init(
        account!: SocialAccount14_Oneof_Account = SocialAccount14_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount14_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount14_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount14_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount14): SocialAccount14 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount14 {
        return SocialAccount14().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount14() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount14(); _x.unpack(src); _x }
}

public enum SocialAccount14_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount14_Oneof_Account {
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

public enum Example14_Kind14 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example14_Kind14 { A }

    public static func parse(value: Int32): Example14_Kind14 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example14_Kind14", value)
        }
    }
}

public class Example14 <: MessageLite & TypedMessage<Example14> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example14): Example14 { m_innerCopyFrom(src); return this }
    public func clone(): Example14 { return Example14().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example14() }
    public static func fromBytes(src: BytesReader) { let m = Example14(); m.unpack(src); m }
}

public class A14 <: MessageLite & TypedMessage<A14> {
    public let kind: RepeatedField<Kind14>

    public init(
        kind!: Array<Kind14> = []
    ) {
        this.kind = RepeatedField<Kind14>(kind)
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

    public func copyFrom(src: A14): A14 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A14 {
        return A14().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind14.parse(_s.parseInt32())) } } else { s_add(kind, Kind14.parse(src.parseInt32())) }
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

    public static func empty() { A14() }
    public static func fromBytes(src: BytesReader) { let _x = A14(); _x.unpack(src); _x }
}

public class Person15 <: MessageLite & TypedMessage<Person15> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone15>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount15>(socialAccounts)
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

    public func copyFrom(src: Person15): Person15 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person15 {
        return Person15().copyFrom(this)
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

    public static func empty() { Person15() }
    public static func fromBytes(src: BytesReader) { let _x = Person15(); _x.unpack(src); _x }
}

public class Phone15 <: MessageLite & TypedMessage<Phone15> {
    private var p_phoneType: PhoneType15
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType15 = PhoneType15.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType15 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType15.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone15): Phone15 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone15 {
        return Phone15().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType15.parse(src.parseInt32())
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

    public static func empty() { Phone15() }
    public static func fromBytes(src: BytesReader) { let _x = Phone15(); _x.unpack(src); _x }
}

public class SocialAccount15 <: MessageLite & TypedMessage<SocialAccount15> {
    private var p_account: SocialAccount15_Oneof_Account

    public init(
        account!: SocialAccount15_Oneof_Account = SocialAccount15_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount15_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount15_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount15_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount15): SocialAccount15 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount15 {
        return SocialAccount15().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount15() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount15(); _x.unpack(src); _x }
}

public enum SocialAccount15_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount15_Oneof_Account {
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

public enum Example15_Kind15 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example15_Kind15 { A }

    public static func parse(value: Int32): Example15_Kind15 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example15_Kind15", value)
        }
    }
}

public class Example15 <: MessageLite & TypedMessage<Example15> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example15): Example15 { m_innerCopyFrom(src); return this }
    public func clone(): Example15 { return Example15().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example15() }
    public static func fromBytes(src: BytesReader) { let m = Example15(); m.unpack(src); m }
}

public class A15 <: MessageLite & TypedMessage<A15> {
    public let kind: RepeatedField<Kind15>

    public init(
        kind!: Array<Kind15> = []
    ) {
        this.kind = RepeatedField<Kind15>(kind)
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

    public func copyFrom(src: A15): A15 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A15 {
        return A15().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind15.parse(_s.parseInt32())) } } else { s_add(kind, Kind15.parse(src.parseInt32())) }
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

    public static func empty() { A15() }
    public static func fromBytes(src: BytesReader) { let _x = A15(); _x.unpack(src); _x }
}

public class Person16 <: MessageLite & TypedMessage<Person16> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone16>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount16>(socialAccounts)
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

    public func copyFrom(src: Person16): Person16 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person16 {
        return Person16().copyFrom(this)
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

    public static func empty() { Person16() }
    public static func fromBytes(src: BytesReader) { let _x = Person16(); _x.unpack(src); _x }
}

public class Phone16 <: MessageLite & TypedMessage<Phone16> {
    private var p_phoneType: PhoneType16
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType16 = PhoneType16.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType16 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType16.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone16): Phone16 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone16 {
        return Phone16().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType16.parse(src.parseInt32())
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

    public static func empty() { Phone16() }
    public static func fromBytes(src: BytesReader) { let _x = Phone16(); _x.unpack(src); _x }
}

public class SocialAccount16 <: MessageLite & TypedMessage<SocialAccount16> {
    private var p_account: SocialAccount16_Oneof_Account

    public init(
        account!: SocialAccount16_Oneof_Account = SocialAccount16_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount16_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount16_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount16_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount16): SocialAccount16 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount16 {
        return SocialAccount16().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount16() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount16(); _x.unpack(src); _x }
}

public enum SocialAccount16_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount16_Oneof_Account {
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

public enum Example16_Kind16 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example16_Kind16 { A }

    public static func parse(value: Int32): Example16_Kind16 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example16_Kind16", value)
        }
    }
}

public class Example16 <: MessageLite & TypedMessage<Example16> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example16): Example16 { m_innerCopyFrom(src); return this }
    public func clone(): Example16 { return Example16().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example16() }
    public static func fromBytes(src: BytesReader) { let m = Example16(); m.unpack(src); m }
}

public class A16 <: MessageLite & TypedMessage<A16> {
    public let kind: RepeatedField<Kind16>

    public init(
        kind!: Array<Kind16> = []
    ) {
        this.kind = RepeatedField<Kind16>(kind)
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

    public func copyFrom(src: A16): A16 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A16 {
        return A16().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind16.parse(_s.parseInt32())) } } else { s_add(kind, Kind16.parse(src.parseInt32())) }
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

    public static func empty() { A16() }
    public static func fromBytes(src: BytesReader) { let _x = A16(); _x.unpack(src); _x }
}

public class Person17 <: MessageLite & TypedMessage<Person17> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone17>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount17>(socialAccounts)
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

    public func copyFrom(src: Person17): Person17 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person17 {
        return Person17().copyFrom(this)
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

    public static func empty() { Person17() }
    public static func fromBytes(src: BytesReader) { let _x = Person17(); _x.unpack(src); _x }
}

public class Phone17 <: MessageLite & TypedMessage<Phone17> {
    private var p_phoneType: PhoneType17
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType17 = PhoneType17.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType17 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType17.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone17): Phone17 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone17 {
        return Phone17().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType17.parse(src.parseInt32())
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

    public static func empty() { Phone17() }
    public static func fromBytes(src: BytesReader) { let _x = Phone17(); _x.unpack(src); _x }
}

public class SocialAccount17 <: MessageLite & TypedMessage<SocialAccount17> {
    private var p_account: SocialAccount17_Oneof_Account

    public init(
        account!: SocialAccount17_Oneof_Account = SocialAccount17_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount17_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount17_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount17_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount17): SocialAccount17 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount17 {
        return SocialAccount17().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount17() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount17(); _x.unpack(src); _x }
}

public enum SocialAccount17_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount17_Oneof_Account {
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

public enum Example17_Kind17 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example17_Kind17 { A }

    public static func parse(value: Int32): Example17_Kind17 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example17_Kind17", value)
        }
    }
}

public class Example17 <: MessageLite & TypedMessage<Example17> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example17): Example17 { m_innerCopyFrom(src); return this }
    public func clone(): Example17 { return Example17().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example17() }
    public static func fromBytes(src: BytesReader) { let m = Example17(); m.unpack(src); m }
}

public class A17 <: MessageLite & TypedMessage<A17> {
    public let kind: RepeatedField<Kind17>

    public init(
        kind!: Array<Kind17> = []
    ) {
        this.kind = RepeatedField<Kind17>(kind)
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

    public func copyFrom(src: A17): A17 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A17 {
        return A17().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind17.parse(_s.parseInt32())) } } else { s_add(kind, Kind17.parse(src.parseInt32())) }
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

    public static func empty() { A17() }
    public static func fromBytes(src: BytesReader) { let _x = A17(); _x.unpack(src); _x }
}

public class Person18 <: MessageLite & TypedMessage<Person18> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone18>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount18>(socialAccounts)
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

    public func copyFrom(src: Person18): Person18 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person18 {
        return Person18().copyFrom(this)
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

    public static func empty() { Person18() }
    public static func fromBytes(src: BytesReader) { let _x = Person18(); _x.unpack(src); _x }
}

public class Phone18 <: MessageLite & TypedMessage<Phone18> {
    private var p_phoneType: PhoneType18
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType18 = PhoneType18.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType18 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType18.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone18): Phone18 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone18 {
        return Phone18().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType18.parse(src.parseInt32())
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

    public static func empty() { Phone18() }
    public static func fromBytes(src: BytesReader) { let _x = Phone18(); _x.unpack(src); _x }
}

public class SocialAccount18 <: MessageLite & TypedMessage<SocialAccount18> {
    private var p_account: SocialAccount18_Oneof_Account

    public init(
        account!: SocialAccount18_Oneof_Account = SocialAccount18_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount18_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount18_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount18_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount18): SocialAccount18 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount18 {
        return SocialAccount18().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount18() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount18(); _x.unpack(src); _x }
}

public enum SocialAccount18_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount18_Oneof_Account {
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

public enum Example18_Kind18 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example18_Kind18 { A }

    public static func parse(value: Int32): Example18_Kind18 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example18_Kind18", value)
        }
    }
}

public class Example18 <: MessageLite & TypedMessage<Example18> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example18): Example18 { m_innerCopyFrom(src); return this }
    public func clone(): Example18 { return Example18().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example18() }
    public static func fromBytes(src: BytesReader) { let m = Example18(); m.unpack(src); m }
}

public class A18 <: MessageLite & TypedMessage<A18> {
    public let kind: RepeatedField<Kind18>

    public init(
        kind!: Array<Kind18> = []
    ) {
        this.kind = RepeatedField<Kind18>(kind)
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

    public func copyFrom(src: A18): A18 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A18 {
        return A18().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind18.parse(_s.parseInt32())) } } else { s_add(kind, Kind18.parse(src.parseInt32())) }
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

    public static func empty() { A18() }
    public static func fromBytes(src: BytesReader) { let _x = A18(); _x.unpack(src); _x }
}

public class Person19 <: MessageLite & TypedMessage<Person19> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone19>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount19>(socialAccounts)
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

    public func copyFrom(src: Person19): Person19 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person19 {
        return Person19().copyFrom(this)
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

    public static func empty() { Person19() }
    public static func fromBytes(src: BytesReader) { let _x = Person19(); _x.unpack(src); _x }
}

public class Phone19 <: MessageLite & TypedMessage<Phone19> {
    private var p_phoneType: PhoneType19
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType19 = PhoneType19.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType19 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType19.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone19): Phone19 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone19 {
        return Phone19().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType19.parse(src.parseInt32())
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

    public static func empty() { Phone19() }
    public static func fromBytes(src: BytesReader) { let _x = Phone19(); _x.unpack(src); _x }
}

public class SocialAccount19 <: MessageLite & TypedMessage<SocialAccount19> {
    private var p_account: SocialAccount19_Oneof_Account

    public init(
        account!: SocialAccount19_Oneof_Account = SocialAccount19_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount19_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount19_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount19_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount19): SocialAccount19 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount19 {
        return SocialAccount19().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount19() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount19(); _x.unpack(src); _x }
}

public enum SocialAccount19_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount19_Oneof_Account {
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

public enum Example19_Kind19 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example19_Kind19 { A }

    public static func parse(value: Int32): Example19_Kind19 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example19_Kind19", value)
        }
    }
}

public class Example19 <: MessageLite & TypedMessage<Example19> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example19): Example19 { m_innerCopyFrom(src); return this }
    public func clone(): Example19 { return Example19().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example19() }
    public static func fromBytes(src: BytesReader) { let m = Example19(); m.unpack(src); m }
}

public class A19 <: MessageLite & TypedMessage<A19> {
    public let kind: RepeatedField<Kind19>

    public init(
        kind!: Array<Kind19> = []
    ) {
        this.kind = RepeatedField<Kind19>(kind)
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

    public func copyFrom(src: A19): A19 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A19 {
        return A19().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind19.parse(_s.parseInt32())) } } else { s_add(kind, Kind19.parse(src.parseInt32())) }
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

    public static func empty() { A19() }
    public static func fromBytes(src: BytesReader) { let _x = A19(); _x.unpack(src); _x }
}

public class Person110 <: MessageLite & TypedMessage<Person110> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone110>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount110>(socialAccounts)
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

    public func copyFrom(src: Person110): Person110 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person110 {
        return Person110().copyFrom(this)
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

    public static func empty() { Person110() }
    public static func fromBytes(src: BytesReader) { let _x = Person110(); _x.unpack(src); _x }
}

public class Phone110 <: MessageLite & TypedMessage<Phone110> {
    private var p_phoneType: PhoneType110
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType110 = PhoneType110.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType110 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType110.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone110): Phone110 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone110 {
        return Phone110().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType110.parse(src.parseInt32())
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

    public static func empty() { Phone110() }
    public static func fromBytes(src: BytesReader) { let _x = Phone110(); _x.unpack(src); _x }
}

public class SocialAccount110 <: MessageLite & TypedMessage<SocialAccount110> {
    private var p_account: SocialAccount110_Oneof_Account

    public init(
        account!: SocialAccount110_Oneof_Account = SocialAccount110_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount110_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount110_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount110_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount110): SocialAccount110 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount110 {
        return SocialAccount110().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount110() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount110(); _x.unpack(src); _x }
}

public enum SocialAccount110_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount110_Oneof_Account {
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

public enum Example110_Kind110 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example110_Kind110 { A }

    public static func parse(value: Int32): Example110_Kind110 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example110_Kind110", value)
        }
    }
}

public class Example110 <: MessageLite & TypedMessage<Example110> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example110): Example110 { m_innerCopyFrom(src); return this }
    public func clone(): Example110 { return Example110().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example110() }
    public static func fromBytes(src: BytesReader) { let m = Example110(); m.unpack(src); m }
}

public class A110 <: MessageLite & TypedMessage<A110> {
    public let kind: RepeatedField<Kind110>

    public init(
        kind!: Array<Kind110> = []
    ) {
        this.kind = RepeatedField<Kind110>(kind)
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

    public func copyFrom(src: A110): A110 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A110 {
        return A110().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind110.parse(_s.parseInt32())) } } else { s_add(kind, Kind110.parse(src.parseInt32())) }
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

    public static func empty() { A110() }
    public static func fromBytes(src: BytesReader) { let _x = A110(); _x.unpack(src); _x }
}

public enum PhoneType11 {
    MOBILE110 | HOME111 | WORK211

    public func value(): Int32 {
        match(this) {
            case MOBILE110 => 0
            case HOME111 => 1
            case WORK211 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE110 => true case _ => false } }

    public static func empty(): PhoneType11 { MOBILE110 }

    public static func parse(value: Int32): PhoneType11 {
        match(value) {
            case 0 => MOBILE110
            case 1 => HOME111
            case 2 => WORK211
            case _ => throw InvalidEnumValueException("PhoneType11", value)
        }
    }
}

public enum Kind11 {
    KA11

    public func value(): Int32 {
        match(this) {
            case KA11 => 0
        }
    }

    public func isEmpty() { match (this) { case KA11 => true case _ => false } }

    public static func empty(): Kind11 { KA11 }

    public static func parse(value: Int32): Kind11 {
        match(value) {
            case 0 => KA11
            case _ => throw InvalidEnumValueException("Kind11", value)
        }
    }
}

public enum PhoneType12 {
    MOBILE120 | HOME112 | WORK212

    public func value(): Int32 {
        match(this) {
            case MOBILE120 => 0
            case HOME112 => 1
            case WORK212 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE120 => true case _ => false } }

    public static func empty(): PhoneType12 { MOBILE120 }

    public static func parse(value: Int32): PhoneType12 {
        match(value) {
            case 0 => MOBILE120
            case 1 => HOME112
            case 2 => WORK212
            case _ => throw InvalidEnumValueException("PhoneType12", value)
        }
    }
}

public enum Kind12 {
    KA12

    public func value(): Int32 {
        match(this) {
            case KA12 => 0
        }
    }

    public func isEmpty() { match (this) { case KA12 => true case _ => false } }

    public static func empty(): Kind12 { KA12 }

    public static func parse(value: Int32): Kind12 {
        match(value) {
            case 0 => KA12
            case _ => throw InvalidEnumValueException("Kind12", value)
        }
    }
}

public enum PhoneType13 {
    MOBILE130 | HOME113 | WORK213

    public func value(): Int32 {
        match(this) {
            case MOBILE130 => 0
            case HOME113 => 1
            case WORK213 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE130 => true case _ => false } }

    public static func empty(): PhoneType13 { MOBILE130 }

    public static func parse(value: Int32): PhoneType13 {
        match(value) {
            case 0 => MOBILE130
            case 1 => HOME113
            case 2 => WORK213
            case _ => throw InvalidEnumValueException("PhoneType13", value)
        }
    }
}

public enum Kind13 {
    KA13

    public func value(): Int32 {
        match(this) {
            case KA13 => 0
        }
    }

    public func isEmpty() { match (this) { case KA13 => true case _ => false } }

    public static func empty(): Kind13 { KA13 }

    public static func parse(value: Int32): Kind13 {
        match(value) {
            case 0 => KA13
            case _ => throw InvalidEnumValueException("Kind13", value)
        }
    }
}

public enum PhoneType14 {
    MOBILE140 | HOME114 | WORK214

    public func value(): Int32 {
        match(this) {
            case MOBILE140 => 0
            case HOME114 => 1
            case WORK214 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE140 => true case _ => false } }

    public static func empty(): PhoneType14 { MOBILE140 }

    public static func parse(value: Int32): PhoneType14 {
        match(value) {
            case 0 => MOBILE140
            case 1 => HOME114
            case 2 => WORK214
            case _ => throw InvalidEnumValueException("PhoneType14", value)
        }
    }
}

public enum Kind14 {
    KA14

    public func value(): Int32 {
        match(this) {
            case KA14 => 0
        }
    }

    public func isEmpty() { match (this) { case KA14 => true case _ => false } }

    public static func empty(): Kind14 { KA14 }

    public static func parse(value: Int32): Kind14 {
        match(value) {
            case 0 => KA14
            case _ => throw InvalidEnumValueException("Kind14", value)
        }
    }
}

public enum PhoneType15 {
    MOBILE150 | HOME115 | WORK215

    public func value(): Int32 {
        match(this) {
            case MOBILE150 => 0
            case HOME115 => 1
            case WORK215 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE150 => true case _ => false } }

    public static func empty(): PhoneType15 { MOBILE150 }

    public static func parse(value: Int32): PhoneType15 {
        match(value) {
            case 0 => MOBILE150
            case 1 => HOME115
            case 2 => WORK215
            case _ => throw InvalidEnumValueException("PhoneType15", value)
        }
    }
}

public enum Kind15 {
    KA15

    public func value(): Int32 {
        match(this) {
            case KA15 => 0
        }
    }

    public func isEmpty() { match (this) { case KA15 => true case _ => false } }

    public static func empty(): Kind15 { KA15 }

    public static func parse(value: Int32): Kind15 {
        match(value) {
            case 0 => KA15
            case _ => throw InvalidEnumValueException("Kind15", value)
        }
    }
}

public enum PhoneType16 {
    MOBILE160 | HOME116 | WORK216

    public func value(): Int32 {
        match(this) {
            case MOBILE160 => 0
            case HOME116 => 1
            case WORK216 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE160 => true case _ => false } }

    public static func empty(): PhoneType16 { MOBILE160 }

    public static func parse(value: Int32): PhoneType16 {
        match(value) {
            case 0 => MOBILE160
            case 1 => HOME116
            case 2 => WORK216
            case _ => throw InvalidEnumValueException("PhoneType16", value)
        }
    }
}

public enum Kind16 {
    KA16

    public func value(): Int32 {
        match(this) {
            case KA16 => 0
        }
    }

    public func isEmpty() { match (this) { case KA16 => true case _ => false } }

    public static func empty(): Kind16 { KA16 }

    public static func parse(value: Int32): Kind16 {
        match(value) {
            case 0 => KA16
            case _ => throw InvalidEnumValueException("Kind16", value)
        }
    }
}

public enum PhoneType17 {
    MOBILE170 | HOME117 | WORK217

    public func value(): Int32 {
        match(this) {
            case MOBILE170 => 0
            case HOME117 => 1
            case WORK217 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE170 => true case _ => false } }

    public static func empty(): PhoneType17 { MOBILE170 }

    public static func parse(value: Int32): PhoneType17 {
        match(value) {
            case 0 => MOBILE170
            case 1 => HOME117
            case 2 => WORK217
            case _ => throw InvalidEnumValueException("PhoneType17", value)
        }
    }
}

public enum Kind17 {
    KA17

    public func value(): Int32 {
        match(this) {
            case KA17 => 0
        }
    }

    public func isEmpty() { match (this) { case KA17 => true case _ => false } }

    public static func empty(): Kind17 { KA17 }

    public static func parse(value: Int32): Kind17 {
        match(value) {
            case 0 => KA17
            case _ => throw InvalidEnumValueException("Kind17", value)
        }
    }
}

public enum PhoneType18 {
    MOBILE180 | HOME118 | WORK218

    public func value(): Int32 {
        match(this) {
            case MOBILE180 => 0
            case HOME118 => 1
            case WORK218 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE180 => true case _ => false } }

    public static func empty(): PhoneType18 { MOBILE180 }

    public static func parse(value: Int32): PhoneType18 {
        match(value) {
            case 0 => MOBILE180
            case 1 => HOME118
            case 2 => WORK218
            case _ => throw InvalidEnumValueException("PhoneType18", value)
        }
    }
}

public enum Kind18 {
    KA18

    public func value(): Int32 {
        match(this) {
            case KA18 => 0
        }
    }

    public func isEmpty() { match (this) { case KA18 => true case _ => false } }

    public static func empty(): Kind18 { KA18 }

    public static func parse(value: Int32): Kind18 {
        match(value) {
            case 0 => KA18
            case _ => throw InvalidEnumValueException("Kind18", value)
        }
    }
}

public enum PhoneType19 {
    MOBILE190 | HOME119 | WORK219

    public func value(): Int32 {
        match(this) {
            case MOBILE190 => 0
            case HOME119 => 1
            case WORK219 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE190 => true case _ => false } }

    public static func empty(): PhoneType19 { MOBILE190 }

    public static func parse(value: Int32): PhoneType19 {
        match(value) {
            case 0 => MOBILE190
            case 1 => HOME119
            case 2 => WORK219
            case _ => throw InvalidEnumValueException("PhoneType19", value)
        }
    }
}

public enum Kind19 {
    KA19

    public func value(): Int32 {
        match(this) {
            case KA19 => 0
        }
    }

    public func isEmpty() { match (this) { case KA19 => true case _ => false } }

    public static func empty(): Kind19 { KA19 }

    public static func parse(value: Int32): Kind19 {
        match(value) {
            case 0 => KA19
            case _ => throw InvalidEnumValueException("Kind19", value)
        }
    }
}

public enum PhoneType110 {
    MOBILE1100 | HOME1110 | WORK2110

    public func value(): Int32 {
        match(this) {
            case MOBILE1100 => 0
            case HOME1110 => 1
            case WORK2110 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE1100 => true case _ => false } }

    public static func empty(): PhoneType110 { MOBILE1100 }

    public static func parse(value: Int32): PhoneType110 {
        match(value) {
            case 0 => MOBILE1100
            case 1 => HOME1110
            case 2 => WORK2110
            case _ => throw InvalidEnumValueException("PhoneType110", value)
        }
    }
}

public enum Kind110 {
    KA110

    public func value(): Int32 {
        match(this) {
            case KA110 => 0
        }
    }

    public func isEmpty() { match (this) { case KA110 => true case _ => false } }

    public static func empty(): Kind110 { KA110 }

    public static func parse(value: Int32): Kind110 {
        match(value) {
            case 0 => KA110
            case _ => throw InvalidEnumValueException("Kind110", value)
        }
    }
}
