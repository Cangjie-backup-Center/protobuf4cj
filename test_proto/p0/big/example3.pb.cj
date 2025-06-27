package p0.big

import std.collection.*
import protobuf.*

public class Person31 <: MessageLite & TypedMessage<Person31> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone31>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount31>(socialAccounts)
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

    public func copyFrom(src: Person31): Person31 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person31 {
        return Person31().copyFrom(this)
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

    public static func empty() { Person31() }
    public static func fromBytes(src: BytesReader) { let _x = Person31(); _x.unpack(src); _x }
}

public class Phone31 <: MessageLite & TypedMessage<Phone31> {
    private var p_phoneType: PhoneType31
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType31 = PhoneType31.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType31 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType31.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone31): Phone31 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone31 {
        return Phone31().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType31.parse(src.parseInt32())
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

    public static func empty() { Phone31() }
    public static func fromBytes(src: BytesReader) { let _x = Phone31(); _x.unpack(src); _x }
}

public class SocialAccount31 <: MessageLite & TypedMessage<SocialAccount31> {
    private var p_account: SocialAccount31_Oneof_Account

    public init(
        account!: SocialAccount31_Oneof_Account = SocialAccount31_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount31_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount31_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount31_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount31): SocialAccount31 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount31 {
        return SocialAccount31().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount31() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount31(); _x.unpack(src); _x }
}

public enum SocialAccount31_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount31_Oneof_Account {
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

public enum Example31_Kind31 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example31_Kind31 { A }

    public static func parse(value: Int32): Example31_Kind31 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example31_Kind31", value)
        }
    }
}

public class Example31 <: MessageLite & TypedMessage<Example31> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example31): Example31 { m_innerCopyFrom(src); return this }
    public func clone(): Example31 { return Example31().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example31() }
    public static func fromBytes(src: BytesReader) { let m = Example31(); m.unpack(src); m }
}

public class A31 <: MessageLite & TypedMessage<A31> {
    public let kind: RepeatedField<Kind31>

    public init(
        kind!: Array<Kind31> = []
    ) {
        this.kind = RepeatedField<Kind31>(kind)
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

    public func copyFrom(src: A31): A31 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A31 {
        return A31().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind31.parse(_s.parseInt32())) } } else { s_add(kind, Kind31.parse(src.parseInt32())) }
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

    public static func empty() { A31() }
    public static func fromBytes(src: BytesReader) { let _x = A31(); _x.unpack(src); _x }
}

public class Person32 <: MessageLite & TypedMessage<Person32> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone32>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount32>(socialAccounts)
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

    public func copyFrom(src: Person32): Person32 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person32 {
        return Person32().copyFrom(this)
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

    public static func empty() { Person32() }
    public static func fromBytes(src: BytesReader) { let _x = Person32(); _x.unpack(src); _x }
}

public class Phone32 <: MessageLite & TypedMessage<Phone32> {
    private var p_phoneType: PhoneType32
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType32 = PhoneType32.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType32 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType32.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone32): Phone32 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone32 {
        return Phone32().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType32.parse(src.parseInt32())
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

    public static func empty() { Phone32() }
    public static func fromBytes(src: BytesReader) { let _x = Phone32(); _x.unpack(src); _x }
}

public class SocialAccount32 <: MessageLite & TypedMessage<SocialAccount32> {
    private var p_account: SocialAccount32_Oneof_Account

    public init(
        account!: SocialAccount32_Oneof_Account = SocialAccount32_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount32_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount32_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount32_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount32): SocialAccount32 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount32 {
        return SocialAccount32().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount32() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount32(); _x.unpack(src); _x }
}

public enum SocialAccount32_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount32_Oneof_Account {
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

public enum Example32_Kind32 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example32_Kind32 { A }

    public static func parse(value: Int32): Example32_Kind32 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example32_Kind32", value)
        }
    }
}

public class Example32 <: MessageLite & TypedMessage<Example32> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example32): Example32 { m_innerCopyFrom(src); return this }
    public func clone(): Example32 { return Example32().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example32() }
    public static func fromBytes(src: BytesReader) { let m = Example32(); m.unpack(src); m }
}

public class A32 <: MessageLite & TypedMessage<A32> {
    public let kind: RepeatedField<Kind32>

    public init(
        kind!: Array<Kind32> = []
    ) {
        this.kind = RepeatedField<Kind32>(kind)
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

    public func copyFrom(src: A32): A32 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A32 {
        return A32().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind32.parse(_s.parseInt32())) } } else { s_add(kind, Kind32.parse(src.parseInt32())) }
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

    public static func empty() { A32() }
    public static func fromBytes(src: BytesReader) { let _x = A32(); _x.unpack(src); _x }
}

public class Person33 <: MessageLite & TypedMessage<Person33> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone33>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount33>(socialAccounts)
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

    public func copyFrom(src: Person33): Person33 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person33 {
        return Person33().copyFrom(this)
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

    public static func empty() { Person33() }
    public static func fromBytes(src: BytesReader) { let _x = Person33(); _x.unpack(src); _x }
}

public class Phone33 <: MessageLite & TypedMessage<Phone33> {
    private var p_phoneType: PhoneType33
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType33 = PhoneType33.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType33 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType33.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone33): Phone33 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone33 {
        return Phone33().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType33.parse(src.parseInt32())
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

    public static func empty() { Phone33() }
    public static func fromBytes(src: BytesReader) { let _x = Phone33(); _x.unpack(src); _x }
}

public class SocialAccount33 <: MessageLite & TypedMessage<SocialAccount33> {
    private var p_account: SocialAccount33_Oneof_Account

    public init(
        account!: SocialAccount33_Oneof_Account = SocialAccount33_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount33_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount33_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount33_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount33): SocialAccount33 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount33 {
        return SocialAccount33().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount33() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount33(); _x.unpack(src); _x }
}

public enum SocialAccount33_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount33_Oneof_Account {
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

public enum Example33_Kind33 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example33_Kind33 { A }

    public static func parse(value: Int32): Example33_Kind33 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example33_Kind33", value)
        }
    }
}

public class Example33 <: MessageLite & TypedMessage<Example33> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example33): Example33 { m_innerCopyFrom(src); return this }
    public func clone(): Example33 { return Example33().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example33() }
    public static func fromBytes(src: BytesReader) { let m = Example33(); m.unpack(src); m }
}

public class A33 <: MessageLite & TypedMessage<A33> {
    public let kind: RepeatedField<Kind33>

    public init(
        kind!: Array<Kind33> = []
    ) {
        this.kind = RepeatedField<Kind33>(kind)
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

    public func copyFrom(src: A33): A33 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A33 {
        return A33().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind33.parse(_s.parseInt32())) } } else { s_add(kind, Kind33.parse(src.parseInt32())) }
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

    public static func empty() { A33() }
    public static func fromBytes(src: BytesReader) { let _x = A33(); _x.unpack(src); _x }
}

public class Person34 <: MessageLite & TypedMessage<Person34> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone34>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount34>(socialAccounts)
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

    public func copyFrom(src: Person34): Person34 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person34 {
        return Person34().copyFrom(this)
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

    public static func empty() { Person34() }
    public static func fromBytes(src: BytesReader) { let _x = Person34(); _x.unpack(src); _x }
}

public class Phone34 <: MessageLite & TypedMessage<Phone34> {
    private var p_phoneType: PhoneType34
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType34 = PhoneType34.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType34 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType34.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone34): Phone34 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone34 {
        return Phone34().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType34.parse(src.parseInt32())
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

    public static func empty() { Phone34() }
    public static func fromBytes(src: BytesReader) { let _x = Phone34(); _x.unpack(src); _x }
}

public class SocialAccount34 <: MessageLite & TypedMessage<SocialAccount34> {
    private var p_account: SocialAccount34_Oneof_Account

    public init(
        account!: SocialAccount34_Oneof_Account = SocialAccount34_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount34_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount34_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount34_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount34): SocialAccount34 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount34 {
        return SocialAccount34().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount34() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount34(); _x.unpack(src); _x }
}

public enum SocialAccount34_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount34_Oneof_Account {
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

public enum Example34_Kind34 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example34_Kind34 { A }

    public static func parse(value: Int32): Example34_Kind34 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example34_Kind34", value)
        }
    }
}

public class Example34 <: MessageLite & TypedMessage<Example34> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example34): Example34 { m_innerCopyFrom(src); return this }
    public func clone(): Example34 { return Example34().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example34() }
    public static func fromBytes(src: BytesReader) { let m = Example34(); m.unpack(src); m }
}

public class A34 <: MessageLite & TypedMessage<A34> {
    public let kind: RepeatedField<Kind34>

    public init(
        kind!: Array<Kind34> = []
    ) {
        this.kind = RepeatedField<Kind34>(kind)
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

    public func copyFrom(src: A34): A34 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A34 {
        return A34().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind34.parse(_s.parseInt32())) } } else { s_add(kind, Kind34.parse(src.parseInt32())) }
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

    public static func empty() { A34() }
    public static func fromBytes(src: BytesReader) { let _x = A34(); _x.unpack(src); _x }
}

public class Person35 <: MessageLite & TypedMessage<Person35> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone35>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount35>(socialAccounts)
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

    public func copyFrom(src: Person35): Person35 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person35 {
        return Person35().copyFrom(this)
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

    public static func empty() { Person35() }
    public static func fromBytes(src: BytesReader) { let _x = Person35(); _x.unpack(src); _x }
}

public class Phone35 <: MessageLite & TypedMessage<Phone35> {
    private var p_phoneType: PhoneType35
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType35 = PhoneType35.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType35 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType35.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone35): Phone35 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone35 {
        return Phone35().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType35.parse(src.parseInt32())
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

    public static func empty() { Phone35() }
    public static func fromBytes(src: BytesReader) { let _x = Phone35(); _x.unpack(src); _x }
}

public class SocialAccount35 <: MessageLite & TypedMessage<SocialAccount35> {
    private var p_account: SocialAccount35_Oneof_Account

    public init(
        account!: SocialAccount35_Oneof_Account = SocialAccount35_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount35_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount35_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount35_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount35): SocialAccount35 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount35 {
        return SocialAccount35().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount35() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount35(); _x.unpack(src); _x }
}

public enum SocialAccount35_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount35_Oneof_Account {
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

public enum Example35_Kind35 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example35_Kind35 { A }

    public static func parse(value: Int32): Example35_Kind35 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example35_Kind35", value)
        }
    }
}

public class Example35 <: MessageLite & TypedMessage<Example35> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example35): Example35 { m_innerCopyFrom(src); return this }
    public func clone(): Example35 { return Example35().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example35() }
    public static func fromBytes(src: BytesReader) { let m = Example35(); m.unpack(src); m }
}

public class A35 <: MessageLite & TypedMessage<A35> {
    public let kind: RepeatedField<Kind35>

    public init(
        kind!: Array<Kind35> = []
    ) {
        this.kind = RepeatedField<Kind35>(kind)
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

    public func copyFrom(src: A35): A35 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A35 {
        return A35().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind35.parse(_s.parseInt32())) } } else { s_add(kind, Kind35.parse(src.parseInt32())) }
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

    public static func empty() { A35() }
    public static func fromBytes(src: BytesReader) { let _x = A35(); _x.unpack(src); _x }
}

public class Person36 <: MessageLite & TypedMessage<Person36> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone36>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount36>(socialAccounts)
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

    public func copyFrom(src: Person36): Person36 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person36 {
        return Person36().copyFrom(this)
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

    public static func empty() { Person36() }
    public static func fromBytes(src: BytesReader) { let _x = Person36(); _x.unpack(src); _x }
}

public class Phone36 <: MessageLite & TypedMessage<Phone36> {
    private var p_phoneType: PhoneType36
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType36 = PhoneType36.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType36 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType36.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone36): Phone36 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone36 {
        return Phone36().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType36.parse(src.parseInt32())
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

    public static func empty() { Phone36() }
    public static func fromBytes(src: BytesReader) { let _x = Phone36(); _x.unpack(src); _x }
}

public class SocialAccount36 <: MessageLite & TypedMessage<SocialAccount36> {
    private var p_account: SocialAccount36_Oneof_Account

    public init(
        account!: SocialAccount36_Oneof_Account = SocialAccount36_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount36_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount36_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount36_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount36): SocialAccount36 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount36 {
        return SocialAccount36().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount36() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount36(); _x.unpack(src); _x }
}

public enum SocialAccount36_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount36_Oneof_Account {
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

public enum Example36_Kind36 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example36_Kind36 { A }

    public static func parse(value: Int32): Example36_Kind36 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example36_Kind36", value)
        }
    }
}

public class Example36 <: MessageLite & TypedMessage<Example36> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example36): Example36 { m_innerCopyFrom(src); return this }
    public func clone(): Example36 { return Example36().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example36() }
    public static func fromBytes(src: BytesReader) { let m = Example36(); m.unpack(src); m }
}

public class A36 <: MessageLite & TypedMessage<A36> {
    public let kind: RepeatedField<Kind36>

    public init(
        kind!: Array<Kind36> = []
    ) {
        this.kind = RepeatedField<Kind36>(kind)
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

    public func copyFrom(src: A36): A36 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A36 {
        return A36().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind36.parse(_s.parseInt32())) } } else { s_add(kind, Kind36.parse(src.parseInt32())) }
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

    public static func empty() { A36() }
    public static func fromBytes(src: BytesReader) { let _x = A36(); _x.unpack(src); _x }
}

public class Person37 <: MessageLite & TypedMessage<Person37> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone37>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount37>(socialAccounts)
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

    public func copyFrom(src: Person37): Person37 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person37 {
        return Person37().copyFrom(this)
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

    public static func empty() { Person37() }
    public static func fromBytes(src: BytesReader) { let _x = Person37(); _x.unpack(src); _x }
}

public class Phone37 <: MessageLite & TypedMessage<Phone37> {
    private var p_phoneType: PhoneType37
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType37 = PhoneType37.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType37 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType37.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone37): Phone37 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone37 {
        return Phone37().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType37.parse(src.parseInt32())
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

    public static func empty() { Phone37() }
    public static func fromBytes(src: BytesReader) { let _x = Phone37(); _x.unpack(src); _x }
}

public class SocialAccount37 <: MessageLite & TypedMessage<SocialAccount37> {
    private var p_account: SocialAccount37_Oneof_Account

    public init(
        account!: SocialAccount37_Oneof_Account = SocialAccount37_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount37_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount37_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount37_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount37): SocialAccount37 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount37 {
        return SocialAccount37().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount37() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount37(); _x.unpack(src); _x }
}

public enum SocialAccount37_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount37_Oneof_Account {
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

public enum Example37_Kind37 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example37_Kind37 { A }

    public static func parse(value: Int32): Example37_Kind37 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example37_Kind37", value)
        }
    }
}

public class Example37 <: MessageLite & TypedMessage<Example37> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example37): Example37 { m_innerCopyFrom(src); return this }
    public func clone(): Example37 { return Example37().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example37() }
    public static func fromBytes(src: BytesReader) { let m = Example37(); m.unpack(src); m }
}

public class A37 <: MessageLite & TypedMessage<A37> {
    public let kind: RepeatedField<Kind37>

    public init(
        kind!: Array<Kind37> = []
    ) {
        this.kind = RepeatedField<Kind37>(kind)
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

    public func copyFrom(src: A37): A37 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A37 {
        return A37().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind37.parse(_s.parseInt32())) } } else { s_add(kind, Kind37.parse(src.parseInt32())) }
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

    public static func empty() { A37() }
    public static func fromBytes(src: BytesReader) { let _x = A37(); _x.unpack(src); _x }
}

public class Person38 <: MessageLite & TypedMessage<Person38> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone38>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount38>(socialAccounts)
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

    public func copyFrom(src: Person38): Person38 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person38 {
        return Person38().copyFrom(this)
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

    public static func empty() { Person38() }
    public static func fromBytes(src: BytesReader) { let _x = Person38(); _x.unpack(src); _x }
}

public class Phone38 <: MessageLite & TypedMessage<Phone38> {
    private var p_phoneType: PhoneType38
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType38 = PhoneType38.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType38 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType38.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone38): Phone38 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone38 {
        return Phone38().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType38.parse(src.parseInt32())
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

    public static func empty() { Phone38() }
    public static func fromBytes(src: BytesReader) { let _x = Phone38(); _x.unpack(src); _x }
}

public class SocialAccount38 <: MessageLite & TypedMessage<SocialAccount38> {
    private var p_account: SocialAccount38_Oneof_Account

    public init(
        account!: SocialAccount38_Oneof_Account = SocialAccount38_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount38_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount38_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount38_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount38): SocialAccount38 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount38 {
        return SocialAccount38().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount38() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount38(); _x.unpack(src); _x }
}

public enum SocialAccount38_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount38_Oneof_Account {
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

public enum Example38_Kind38 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example38_Kind38 { A }

    public static func parse(value: Int32): Example38_Kind38 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example38_Kind38", value)
        }
    }
}

public class Example38 <: MessageLite & TypedMessage<Example38> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example38): Example38 { m_innerCopyFrom(src); return this }
    public func clone(): Example38 { return Example38().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example38() }
    public static func fromBytes(src: BytesReader) { let m = Example38(); m.unpack(src); m }
}

public class A38 <: MessageLite & TypedMessage<A38> {
    public let kind: RepeatedField<Kind38>

    public init(
        kind!: Array<Kind38> = []
    ) {
        this.kind = RepeatedField<Kind38>(kind)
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

    public func copyFrom(src: A38): A38 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A38 {
        return A38().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind38.parse(_s.parseInt32())) } } else { s_add(kind, Kind38.parse(src.parseInt32())) }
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

    public static func empty() { A38() }
    public static func fromBytes(src: BytesReader) { let _x = A38(); _x.unpack(src); _x }
}

public class Person39 <: MessageLite & TypedMessage<Person39> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone39>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount39>(socialAccounts)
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

    public func copyFrom(src: Person39): Person39 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person39 {
        return Person39().copyFrom(this)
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

    public static func empty() { Person39() }
    public static func fromBytes(src: BytesReader) { let _x = Person39(); _x.unpack(src); _x }
}

public class Phone39 <: MessageLite & TypedMessage<Phone39> {
    private var p_phoneType: PhoneType39
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType39 = PhoneType39.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType39 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType39.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone39): Phone39 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone39 {
        return Phone39().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType39.parse(src.parseInt32())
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

    public static func empty() { Phone39() }
    public static func fromBytes(src: BytesReader) { let _x = Phone39(); _x.unpack(src); _x }
}

public class SocialAccount39 <: MessageLite & TypedMessage<SocialAccount39> {
    private var p_account: SocialAccount39_Oneof_Account

    public init(
        account!: SocialAccount39_Oneof_Account = SocialAccount39_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount39_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount39_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount39_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount39): SocialAccount39 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount39 {
        return SocialAccount39().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount39() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount39(); _x.unpack(src); _x }
}

public enum SocialAccount39_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount39_Oneof_Account {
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

public enum Example39_Kind39 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example39_Kind39 { A }

    public static func parse(value: Int32): Example39_Kind39 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example39_Kind39", value)
        }
    }
}

public class Example39 <: MessageLite & TypedMessage<Example39> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example39): Example39 { m_innerCopyFrom(src); return this }
    public func clone(): Example39 { return Example39().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example39() }
    public static func fromBytes(src: BytesReader) { let m = Example39(); m.unpack(src); m }
}

public class A39 <: MessageLite & TypedMessage<A39> {
    public let kind: RepeatedField<Kind39>

    public init(
        kind!: Array<Kind39> = []
    ) {
        this.kind = RepeatedField<Kind39>(kind)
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

    public func copyFrom(src: A39): A39 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A39 {
        return A39().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind39.parse(_s.parseInt32())) } } else { s_add(kind, Kind39.parse(src.parseInt32())) }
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

    public static func empty() { A39() }
    public static func fromBytes(src: BytesReader) { let _x = A39(); _x.unpack(src); _x }
}

public class Person310 <: MessageLite & TypedMessage<Person310> {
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
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone310>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount310>(socialAccounts)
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

    public func copyFrom(src: Person310): Person310 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person310 {
        return Person310().copyFrom(this)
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

    public static func empty() { Person310() }
    public static func fromBytes(src: BytesReader) { let _x = Person310(); _x.unpack(src); _x }
}

public class Phone310 <: MessageLite & TypedMessage<Phone310> {
    private var p_phoneType: PhoneType310
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType310 = PhoneType310.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType310 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType310.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone310): Phone310 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone310 {
        return Phone310().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType310.parse(src.parseInt32())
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

    public static func empty() { Phone310() }
    public static func fromBytes(src: BytesReader) { let _x = Phone310(); _x.unpack(src); _x }
}

public class SocialAccount310 <: MessageLite & TypedMessage<SocialAccount310> {
    private var p_account: SocialAccount310_Oneof_Account

    public init(
        account!: SocialAccount310_Oneof_Account = SocialAccount310_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount310_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount310_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount310_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount310): SocialAccount310 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount310 {
        return SocialAccount310().copyFrom(this)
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (p_account) {
            case QQ(_v) => outappend(10); out.packBin(_v)
            case WECHAT(_v) => outappend(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount310() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount310(); _x.unpack(src); _x }
}

public enum SocialAccount310_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount310_Oneof_Account {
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

public enum Example310_Kind310 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example310_Kind310 { A }

    public static func parse(value: Int32): Example310_Kind310 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example310_Kind310", value)
        }
    }
}

public class Example310 <: MessageLite & TypedMessage<Example310> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example310): Example310 { m_innerCopyFrom(src); return this }
    public func clone(): Example310 { return Example310().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example310() }
    public static func fromBytes(src: BytesReader) { let m = Example310(); m.unpack(src); m }
}

public class A310 <: MessageLite & TypedMessage<A310> {
    public let kind: RepeatedField<Kind310>

    public init(
        kind!: Array<Kind310> = []
    ) {
        this.kind = RepeatedField<Kind310>(kind)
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

    public func copyFrom(src: A310): A310 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A310 {
        return A310().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind310.parse(_s.parseInt32())) } } else { s_add(kind, Kind310.parse(src.parseInt32())) }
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

    public static func empty() { A310() }
    public static func fromBytes(src: BytesReader) { let _x = A310(); _x.unpack(src); _x }
}

public enum PhoneType31 {
    MOBILE310 | HOME131 | WORK231

    public func value(): Int32 {
        match(this) {
            case MOBILE310 => 0
            case HOME131 => 1
            case WORK231 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE310 => true case _ => false } }

    public static func empty(): PhoneType31 { MOBILE310 }

    public static func parse(value: Int32): PhoneType31 {
        match(value) {
            case 0 => MOBILE310
            case 1 => HOME131
            case 2 => WORK231
            case _ => throw InvalidEnumValueException("PhoneType31", value)
        }
    }
}

public enum Kind31 {
    KA31

    public func value(): Int32 {
        match(this) {
            case KA31 => 0
        }
    }

    public func isEmpty() { match (this) { case KA31 => true case _ => false } }

    public static func empty(): Kind31 { KA31 }

    public static func parse(value: Int32): Kind31 {
        match(value) {
            case 0 => KA31
            case _ => throw InvalidEnumValueException("Kind31", value)
        }
    }
}

public enum PhoneType32 {
    MOBILE320 | HOME132 | WORK232

    public func value(): Int32 {
        match(this) {
            case MOBILE320 => 0
            case HOME132 => 1
            case WORK232 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE320 => true case _ => false } }

    public static func empty(): PhoneType32 { MOBILE320 }

    public static func parse(value: Int32): PhoneType32 {
        match(value) {
            case 0 => MOBILE320
            case 1 => HOME132
            case 2 => WORK232
            case _ => throw InvalidEnumValueException("PhoneType32", value)
        }
    }
}

public enum Kind32 {
    KA32

    public func value(): Int32 {
        match(this) {
            case KA32 => 0
        }
    }

    public func isEmpty() { match (this) { case KA32 => true case _ => false } }

    public static func empty(): Kind32 { KA32 }

    public static func parse(value: Int32): Kind32 {
        match(value) {
            case 0 => KA32
            case _ => throw InvalidEnumValueException("Kind32", value)
        }
    }
}

public enum PhoneType33 {
    MOBILE330 | HOME133 | WORK233

    public func value(): Int32 {
        match(this) {
            case MOBILE330 => 0
            case HOME133 => 1
            case WORK233 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE330 => true case _ => false } }

    public static func empty(): PhoneType33 { MOBILE330 }

    public static func parse(value: Int32): PhoneType33 {
        match(value) {
            case 0 => MOBILE330
            case 1 => HOME133
            case 2 => WORK233
            case _ => throw InvalidEnumValueException("PhoneType33", value)
        }
    }
}

public enum Kind33 {
    KA33

    public func value(): Int32 {
        match(this) {
            case KA33 => 0
        }
    }

    public func isEmpty() { match (this) { case KA33 => true case _ => false } }

    public static func empty(): Kind33 { KA33 }

    public static func parse(value: Int32): Kind33 {
        match(value) {
            case 0 => KA33
            case _ => throw InvalidEnumValueException("Kind33", value)
        }
    }
}

public enum PhoneType34 {
    MOBILE340 | HOME134 | WORK234

    public func value(): Int32 {
        match(this) {
            case MOBILE340 => 0
            case HOME134 => 1
            case WORK234 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE340 => true case _ => false } }

    public static func empty(): PhoneType34 { MOBILE340 }

    public static func parse(value: Int32): PhoneType34 {
        match(value) {
            case 0 => MOBILE340
            case 1 => HOME134
            case 2 => WORK234
            case _ => throw InvalidEnumValueException("PhoneType34", value)
        }
    }
}

public enum Kind34 {
    KA34

    public func value(): Int32 {
        match(this) {
            case KA34 => 0
        }
    }

    public func isEmpty() { match (this) { case KA34 => true case _ => false } }

    public static func empty(): Kind34 { KA34 }

    public static func parse(value: Int32): Kind34 {
        match(value) {
            case 0 => KA34
            case _ => throw InvalidEnumValueException("Kind34", value)
        }
    }
}

public enum PhoneType35 {
    MOBILE350 | HOME135 | WORK235

    public func value(): Int32 {
        match(this) {
            case MOBILE350 => 0
            case HOME135 => 1
            case WORK235 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE350 => true case _ => false } }

    public static func empty(): PhoneType35 { MOBILE350 }

    public static func parse(value: Int32): PhoneType35 {
        match(value) {
            case 0 => MOBILE350
            case 1 => HOME135
            case 2 => WORK235
            case _ => throw InvalidEnumValueException("PhoneType35", value)
        }
    }
}

public enum Kind35 {
    KA35

    public func value(): Int32 {
        match(this) {
            case KA35 => 0
        }
    }

    public func isEmpty() { match (this) { case KA35 => true case _ => false } }

    public static func empty(): Kind35 { KA35 }

    public static func parse(value: Int32): Kind35 {
        match(value) {
            case 0 => KA35
            case _ => throw InvalidEnumValueException("Kind35", value)
        }
    }
}

public enum PhoneType36 {
    MOBILE360 | HOME136 | WORK236

    public func value(): Int32 {
        match(this) {
            case MOBILE360 => 0
            case HOME136 => 1
            case WORK236 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE360 => true case _ => false } }

    public static func empty(): PhoneType36 { MOBILE360 }

    public static func parse(value: Int32): PhoneType36 {
        match(value) {
            case 0 => MOBILE360
            case 1 => HOME136
            case 2 => WORK236
            case _ => throw InvalidEnumValueException("PhoneType36", value)
        }
    }
}

public enum Kind36 {
    KA36

    public func value(): Int32 {
        match(this) {
            case KA36 => 0
        }
    }

    public func isEmpty() { match (this) { case KA36 => true case _ => false } }

    public static func empty(): Kind36 { KA36 }

    public static func parse(value: Int32): Kind36 {
        match(value) {
            case 0 => KA36
            case _ => throw InvalidEnumValueException("Kind36", value)
        }
    }
}

public enum PhoneType37 {
    MOBILE370 | HOME137 | WORK237

    public func value(): Int32 {
        match(this) {
            case MOBILE370 => 0
            case HOME137 => 1
            case WORK237 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE370 => true case _ => false } }

    public static func empty(): PhoneType37 { MOBILE370 }

    public static func parse(value: Int32): PhoneType37 {
        match(value) {
            case 0 => MOBILE370
            case 1 => HOME137
            case 2 => WORK237
            case _ => throw InvalidEnumValueException("PhoneType37", value)
        }
    }
}

public enum Kind37 {
    KA37

    public func value(): Int32 {
        match(this) {
            case KA37 => 0
        }
    }

    public func isEmpty() { match (this) { case KA37 => true case _ => false } }

    public static func empty(): Kind37 { KA37 }

    public static func parse(value: Int32): Kind37 {
        match(value) {
            case 0 => KA37
            case _ => throw InvalidEnumValueException("Kind37", value)
        }
    }
}

public enum PhoneType38 {
    MOBILE380 | HOME138 | WORK238

    public func value(): Int32 {
        match(this) {
            case MOBILE380 => 0
            case HOME138 => 1
            case WORK238 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE380 => true case _ => false } }

    public static func empty(): PhoneType38 { MOBILE380 }

    public static func parse(value: Int32): PhoneType38 {
        match(value) {
            case 0 => MOBILE380
            case 1 => HOME138
            case 2 => WORK238
            case _ => throw InvalidEnumValueException("PhoneType38", value)
        }
    }
}

public enum Kind38 {
    KA38

    public func value(): Int32 {
        match(this) {
            case KA38 => 0
        }
    }

    public func isEmpty() { match (this) { case KA38 => true case _ => false } }

    public static func empty(): Kind38 { KA38 }

    public static func parse(value: Int32): Kind38 {
        match(value) {
            case 0 => KA38
            case _ => throw InvalidEnumValueException("Kind38", value)
        }
    }
}

public enum PhoneType39 {
    MOBILE390 | HOME139 | WORK239

    public func value(): Int32 {
        match(this) {
            case MOBILE390 => 0
            case HOME139 => 1
            case WORK239 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE390 => true case _ => false } }

    public static func empty(): PhoneType39 { MOBILE390 }

    public static func parse(value: Int32): PhoneType39 {
        match(value) {
            case 0 => MOBILE390
            case 1 => HOME139
            case 2 => WORK239
            case _ => throw InvalidEnumValueException("PhoneType39", value)
        }
    }
}

public enum Kind39 {
    KA39

    public func value(): Int32 {
        match(this) {
            case KA39 => 0
        }
    }

    public func isEmpty() { match (this) { case KA39 => true case _ => false } }

    public static func empty(): Kind39 { KA39 }

    public static func parse(value: Int32): Kind39 {
        match(value) {
            case 0 => KA39
            case _ => throw InvalidEnumValueException("Kind39", value)
        }
    }
}

public enum PhoneType310 {
    MOBILE3100 | HOME1310 | WORK2310

    public func value(): Int32 {
        match(this) {
            case MOBILE3100 => 0
            case HOME1310 => 1
            case WORK2310 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE3100 => true case _ => false } }

    public static func empty(): PhoneType310 { MOBILE3100 }

    public static func parse(value: Int32): PhoneType310 {
        match(value) {
            case 0 => MOBILE3100
            case 1 => HOME1310
            case 2 => WORK2310
            case _ => throw InvalidEnumValueException("PhoneType310", value)
        }
    }
}

public enum Kind310 {
    KA310

    public func value(): Int32 {
        match(this) {
            case KA310 => 0
        }
    }

    public func isEmpty() { match (this) { case KA310 => true case _ => false } }

    public static func empty(): Kind310 { KA310 }

    public static func parse(value: Int32): Kind310 {
        match(value) {
            case 0 => KA310
            case _ => throw InvalidEnumValueException("Kind310", value)
        }
    }
}
