package p0.big

import std.collection.*
import protobuf.*

public class Person51 <: MessageLite & TypedMessage<Person51> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone51>
    public let socialAccounts: RepeatedMessage<SocialAccount51>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone51> = [],
        socialAccounts!: Array<SocialAccount51> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone51>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount51>(socialAccounts)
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

    public func copyFrom(src: Person51): Person51 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person51 {
        return Person51().copyFrom(this)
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

    public static func empty() { Person51() }
    public static func fromBytes(src: BytesReader) { let _x = Person51(); _x.unpack(src); _x }
}

public class Phone51 <: MessageLite & TypedMessage<Phone51> {
    private var p_phoneType: PhoneType51
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType51 = PhoneType51.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType51 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType51.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone51): Phone51 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone51 {
        return Phone51().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType51.parse(src.parseInt32())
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

    public static func empty() { Phone51() }
    public static func fromBytes(src: BytesReader) { let _x = Phone51(); _x.unpack(src); _x }
}

public class SocialAccount51 <: MessageLite & TypedMessage<SocialAccount51> {
    private var p_account: SocialAccount51_Oneof_Account

    public init(
        account!: SocialAccount51_Oneof_Account = SocialAccount51_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount51_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount51_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount51_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount51): SocialAccount51 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount51 {
        return SocialAccount51().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount51_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount51_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount51() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount51(); _x.unpack(src); _x }
}

public enum SocialAccount51_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount51_Oneof_Account {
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

public enum Example51_Kind51 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example51_Kind51 { A }

    public static func parse(value: Int32): Example51_Kind51 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example51_Kind51", value)
        }
    }
}

public class Example51 <: MessageLite & TypedMessage<Example51> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example51): Example51 { m_innerCopyFrom(src); return this }
    public func clone(): Example51 { return Example51().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example51() }
    public static func fromBytes(src: BytesReader) { let m = Example51(); m.unpack(src); m }
}

public class A51 <: MessageLite & TypedMessage<A51> {
    public let kind: RepeatedField<Kind51>

    public init(
        kind!: Array<Kind51> = []
    ) {
        this.kind = RepeatedField<Kind51>(kind)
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

    public func copyFrom(src: A51): A51 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A51 {
        return A51().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind51.parse(_s.parseInt32())) } } else { s_add(kind, Kind51.parse(src.parseInt32())) }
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

    public static func empty() { A51() }
    public static func fromBytes(src: BytesReader) { let _x = A51(); _x.unpack(src); _x }
}

public class Person52 <: MessageLite & TypedMessage<Person52> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone52>
    public let socialAccounts: RepeatedMessage<SocialAccount52>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone52> = [],
        socialAccounts!: Array<SocialAccount52> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone52>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount52>(socialAccounts)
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

    public func copyFrom(src: Person52): Person52 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person52 {
        return Person52().copyFrom(this)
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

    public static func empty() { Person52() }
    public static func fromBytes(src: BytesReader) { let _x = Person52(); _x.unpack(src); _x }
}

public class Phone52 <: MessageLite & TypedMessage<Phone52> {
    private var p_phoneType: PhoneType52
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType52 = PhoneType52.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType52 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType52.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone52): Phone52 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone52 {
        return Phone52().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType52.parse(src.parseInt32())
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

    public static func empty() { Phone52() }
    public static func fromBytes(src: BytesReader) { let _x = Phone52(); _x.unpack(src); _x }
}

public class SocialAccount52 <: MessageLite & TypedMessage<SocialAccount52> {
    private var p_account: SocialAccount52_Oneof_Account

    public init(
        account!: SocialAccount52_Oneof_Account = SocialAccount52_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount52_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount52_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount52_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount52): SocialAccount52 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount52 {
        return SocialAccount52().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount52_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount52_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount52() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount52(); _x.unpack(src); _x }
}

public enum SocialAccount52_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount52_Oneof_Account {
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

public enum Example52_Kind52 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example52_Kind52 { A }

    public static func parse(value: Int32): Example52_Kind52 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example52_Kind52", value)
        }
    }
}

public class Example52 <: MessageLite & TypedMessage<Example52> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example52): Example52 { m_innerCopyFrom(src); return this }
    public func clone(): Example52 { return Example52().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example52() }
    public static func fromBytes(src: BytesReader) { let m = Example52(); m.unpack(src); m }
}

public class A52 <: MessageLite & TypedMessage<A52> {
    public let kind: RepeatedField<Kind52>

    public init(
        kind!: Array<Kind52> = []
    ) {
        this.kind = RepeatedField<Kind52>(kind)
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

    public func copyFrom(src: A52): A52 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A52 {
        return A52().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind52.parse(_s.parseInt32())) } } else { s_add(kind, Kind52.parse(src.parseInt32())) }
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

    public static func empty() { A52() }
    public static func fromBytes(src: BytesReader) { let _x = A52(); _x.unpack(src); _x }
}

public class Person53 <: MessageLite & TypedMessage<Person53> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone53>
    public let socialAccounts: RepeatedMessage<SocialAccount53>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone53> = [],
        socialAccounts!: Array<SocialAccount53> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone53>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount53>(socialAccounts)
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

    public func copyFrom(src: Person53): Person53 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person53 {
        return Person53().copyFrom(this)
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

    public static func empty() { Person53() }
    public static func fromBytes(src: BytesReader) { let _x = Person53(); _x.unpack(src); _x }
}

public class Phone53 <: MessageLite & TypedMessage<Phone53> {
    private var p_phoneType: PhoneType53
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType53 = PhoneType53.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType53 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType53.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone53): Phone53 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone53 {
        return Phone53().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType53.parse(src.parseInt32())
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

    public static func empty() { Phone53() }
    public static func fromBytes(src: BytesReader) { let _x = Phone53(); _x.unpack(src); _x }
}

public class SocialAccount53 <: MessageLite & TypedMessage<SocialAccount53> {
    private var p_account: SocialAccount53_Oneof_Account

    public init(
        account!: SocialAccount53_Oneof_Account = SocialAccount53_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount53_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount53_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount53_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount53): SocialAccount53 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount53 {
        return SocialAccount53().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount53_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount53_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount53() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount53(); _x.unpack(src); _x }
}

public enum SocialAccount53_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount53_Oneof_Account {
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

public enum Example53_Kind53 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example53_Kind53 { A }

    public static func parse(value: Int32): Example53_Kind53 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example53_Kind53", value)
        }
    }
}

public class Example53 <: MessageLite & TypedMessage<Example53> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example53): Example53 { m_innerCopyFrom(src); return this }
    public func clone(): Example53 { return Example53().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example53() }
    public static func fromBytes(src: BytesReader) { let m = Example53(); m.unpack(src); m }
}

public class A53 <: MessageLite & TypedMessage<A53> {
    public let kind: RepeatedField<Kind53>

    public init(
        kind!: Array<Kind53> = []
    ) {
        this.kind = RepeatedField<Kind53>(kind)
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

    public func copyFrom(src: A53): A53 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A53 {
        return A53().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind53.parse(_s.parseInt32())) } } else { s_add(kind, Kind53.parse(src.parseInt32())) }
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

    public static func empty() { A53() }
    public static func fromBytes(src: BytesReader) { let _x = A53(); _x.unpack(src); _x }
}

public class Person54 <: MessageLite & TypedMessage<Person54> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone54>
    public let socialAccounts: RepeatedMessage<SocialAccount54>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone54> = [],
        socialAccounts!: Array<SocialAccount54> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone54>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount54>(socialAccounts)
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

    public func copyFrom(src: Person54): Person54 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person54 {
        return Person54().copyFrom(this)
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

    public static func empty() { Person54() }
    public static func fromBytes(src: BytesReader) { let _x = Person54(); _x.unpack(src); _x }
}

public class Phone54 <: MessageLite & TypedMessage<Phone54> {
    private var p_phoneType: PhoneType54
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType54 = PhoneType54.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType54 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType54.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone54): Phone54 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone54 {
        return Phone54().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType54.parse(src.parseInt32())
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

    public static func empty() { Phone54() }
    public static func fromBytes(src: BytesReader) { let _x = Phone54(); _x.unpack(src); _x }
}

public class SocialAccount54 <: MessageLite & TypedMessage<SocialAccount54> {
    private var p_account: SocialAccount54_Oneof_Account

    public init(
        account!: SocialAccount54_Oneof_Account = SocialAccount54_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount54_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount54_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount54_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount54): SocialAccount54 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount54 {
        return SocialAccount54().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount54_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount54_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount54() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount54(); _x.unpack(src); _x }
}

public enum SocialAccount54_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount54_Oneof_Account {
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

public enum Example54_Kind54 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example54_Kind54 { A }

    public static func parse(value: Int32): Example54_Kind54 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example54_Kind54", value)
        }
    }
}

public class Example54 <: MessageLite & TypedMessage<Example54> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example54): Example54 { m_innerCopyFrom(src); return this }
    public func clone(): Example54 { return Example54().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example54() }
    public static func fromBytes(src: BytesReader) { let m = Example54(); m.unpack(src); m }
}

public class A54 <: MessageLite & TypedMessage<A54> {
    public let kind: RepeatedField<Kind54>

    public init(
        kind!: Array<Kind54> = []
    ) {
        this.kind = RepeatedField<Kind54>(kind)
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

    public func copyFrom(src: A54): A54 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A54 {
        return A54().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind54.parse(_s.parseInt32())) } } else { s_add(kind, Kind54.parse(src.parseInt32())) }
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

    public static func empty() { A54() }
    public static func fromBytes(src: BytesReader) { let _x = A54(); _x.unpack(src); _x }
}

public class Person55 <: MessageLite & TypedMessage<Person55> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone55>
    public let socialAccounts: RepeatedMessage<SocialAccount55>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone55> = [],
        socialAccounts!: Array<SocialAccount55> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone55>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount55>(socialAccounts)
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

    public func copyFrom(src: Person55): Person55 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person55 {
        return Person55().copyFrom(this)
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

    public static func empty() { Person55() }
    public static func fromBytes(src: BytesReader) { let _x = Person55(); _x.unpack(src); _x }
}

public class Phone55 <: MessageLite & TypedMessage<Phone55> {
    private var p_phoneType: PhoneType55
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType55 = PhoneType55.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType55 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType55.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone55): Phone55 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone55 {
        return Phone55().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType55.parse(src.parseInt32())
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

    public static func empty() { Phone55() }
    public static func fromBytes(src: BytesReader) { let _x = Phone55(); _x.unpack(src); _x }
}

public class SocialAccount55 <: MessageLite & TypedMessage<SocialAccount55> {
    private var p_account: SocialAccount55_Oneof_Account

    public init(
        account!: SocialAccount55_Oneof_Account = SocialAccount55_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount55_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount55_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount55_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount55): SocialAccount55 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount55 {
        return SocialAccount55().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount55_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount55_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount55() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount55(); _x.unpack(src); _x }
}

public enum SocialAccount55_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount55_Oneof_Account {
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

public enum Example55_Kind55 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example55_Kind55 { A }

    public static func parse(value: Int32): Example55_Kind55 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example55_Kind55", value)
        }
    }
}

public class Example55 <: MessageLite & TypedMessage<Example55> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example55): Example55 { m_innerCopyFrom(src); return this }
    public func clone(): Example55 { return Example55().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example55() }
    public static func fromBytes(src: BytesReader) { let m = Example55(); m.unpack(src); m }
}

public class A55 <: MessageLite & TypedMessage<A55> {
    public let kind: RepeatedField<Kind55>

    public init(
        kind!: Array<Kind55> = []
    ) {
        this.kind = RepeatedField<Kind55>(kind)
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

    public func copyFrom(src: A55): A55 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A55 {
        return A55().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind55.parse(_s.parseInt32())) } } else { s_add(kind, Kind55.parse(src.parseInt32())) }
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

    public static func empty() { A55() }
    public static func fromBytes(src: BytesReader) { let _x = A55(); _x.unpack(src); _x }
}

public class Person56 <: MessageLite & TypedMessage<Person56> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone56>
    public let socialAccounts: RepeatedMessage<SocialAccount56>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone56> = [],
        socialAccounts!: Array<SocialAccount56> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone56>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount56>(socialAccounts)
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

    public func copyFrom(src: Person56): Person56 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person56 {
        return Person56().copyFrom(this)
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

    public static func empty() { Person56() }
    public static func fromBytes(src: BytesReader) { let _x = Person56(); _x.unpack(src); _x }
}

public class Phone56 <: MessageLite & TypedMessage<Phone56> {
    private var p_phoneType: PhoneType56
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType56 = PhoneType56.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType56 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType56.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone56): Phone56 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone56 {
        return Phone56().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType56.parse(src.parseInt32())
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

    public static func empty() { Phone56() }
    public static func fromBytes(src: BytesReader) { let _x = Phone56(); _x.unpack(src); _x }
}

public class SocialAccount56 <: MessageLite & TypedMessage<SocialAccount56> {
    private var p_account: SocialAccount56_Oneof_Account

    public init(
        account!: SocialAccount56_Oneof_Account = SocialAccount56_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount56_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount56_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount56_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount56): SocialAccount56 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount56 {
        return SocialAccount56().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount56_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount56_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount56() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount56(); _x.unpack(src); _x }
}

public enum SocialAccount56_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount56_Oneof_Account {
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

public enum Example56_Kind56 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example56_Kind56 { A }

    public static func parse(value: Int32): Example56_Kind56 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example56_Kind56", value)
        }
    }
}

public class Example56 <: MessageLite & TypedMessage<Example56> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example56): Example56 { m_innerCopyFrom(src); return this }
    public func clone(): Example56 { return Example56().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example56() }
    public static func fromBytes(src: BytesReader) { let m = Example56(); m.unpack(src); m }
}

public class A56 <: MessageLite & TypedMessage<A56> {
    public let kind: RepeatedField<Kind56>

    public init(
        kind!: Array<Kind56> = []
    ) {
        this.kind = RepeatedField<Kind56>(kind)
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

    public func copyFrom(src: A56): A56 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A56 {
        return A56().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind56.parse(_s.parseInt32())) } } else { s_add(kind, Kind56.parse(src.parseInt32())) }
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

    public static func empty() { A56() }
    public static func fromBytes(src: BytesReader) { let _x = A56(); _x.unpack(src); _x }
}

public class Person57 <: MessageLite & TypedMessage<Person57> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone57>
    public let socialAccounts: RepeatedMessage<SocialAccount57>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone57> = [],
        socialAccounts!: Array<SocialAccount57> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone57>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount57>(socialAccounts)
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

    public func copyFrom(src: Person57): Person57 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person57 {
        return Person57().copyFrom(this)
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

    public static func empty() { Person57() }
    public static func fromBytes(src: BytesReader) { let _x = Person57(); _x.unpack(src); _x }
}

public class Phone57 <: MessageLite & TypedMessage<Phone57> {
    private var p_phoneType: PhoneType57
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType57 = PhoneType57.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType57 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType57.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone57): Phone57 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone57 {
        return Phone57().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType57.parse(src.parseInt32())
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

    public static func empty() { Phone57() }
    public static func fromBytes(src: BytesReader) { let _x = Phone57(); _x.unpack(src); _x }
}

public class SocialAccount57 <: MessageLite & TypedMessage<SocialAccount57> {
    private var p_account: SocialAccount57_Oneof_Account

    public init(
        account!: SocialAccount57_Oneof_Account = SocialAccount57_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount57_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount57_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount57_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount57): SocialAccount57 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount57 {
        return SocialAccount57().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount57_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount57_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount57() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount57(); _x.unpack(src); _x }
}

public enum SocialAccount57_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount57_Oneof_Account {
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

public enum Example57_Kind57 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example57_Kind57 { A }

    public static func parse(value: Int32): Example57_Kind57 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example57_Kind57", value)
        }
    }
}

public class Example57 <: MessageLite & TypedMessage<Example57> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example57): Example57 { m_innerCopyFrom(src); return this }
    public func clone(): Example57 { return Example57().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example57() }
    public static func fromBytes(src: BytesReader) { let m = Example57(); m.unpack(src); m }
}

public class A57 <: MessageLite & TypedMessage<A57> {
    public let kind: RepeatedField<Kind57>

    public init(
        kind!: Array<Kind57> = []
    ) {
        this.kind = RepeatedField<Kind57>(kind)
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

    public func copyFrom(src: A57): A57 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A57 {
        return A57().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind57.parse(_s.parseInt32())) } } else { s_add(kind, Kind57.parse(src.parseInt32())) }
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

    public static func empty() { A57() }
    public static func fromBytes(src: BytesReader) { let _x = A57(); _x.unpack(src); _x }
}

public class Person58 <: MessageLite & TypedMessage<Person58> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone58>
    public let socialAccounts: RepeatedMessage<SocialAccount58>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone58> = [],
        socialAccounts!: Array<SocialAccount58> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone58>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount58>(socialAccounts)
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

    public func copyFrom(src: Person58): Person58 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person58 {
        return Person58().copyFrom(this)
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

    public static func empty() { Person58() }
    public static func fromBytes(src: BytesReader) { let _x = Person58(); _x.unpack(src); _x }
}

public class Phone58 <: MessageLite & TypedMessage<Phone58> {
    private var p_phoneType: PhoneType58
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType58 = PhoneType58.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType58 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType58.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone58): Phone58 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone58 {
        return Phone58().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType58.parse(src.parseInt32())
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

    public static func empty() { Phone58() }
    public static func fromBytes(src: BytesReader) { let _x = Phone58(); _x.unpack(src); _x }
}

public class SocialAccount58 <: MessageLite & TypedMessage<SocialAccount58> {
    private var p_account: SocialAccount58_Oneof_Account

    public init(
        account!: SocialAccount58_Oneof_Account = SocialAccount58_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount58_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount58_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount58_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount58): SocialAccount58 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount58 {
        return SocialAccount58().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount58_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount58_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount58() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount58(); _x.unpack(src); _x }
}

public enum SocialAccount58_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount58_Oneof_Account {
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

public enum Example58_Kind58 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example58_Kind58 { A }

    public static func parse(value: Int32): Example58_Kind58 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example58_Kind58", value)
        }
    }
}

public class Example58 <: MessageLite & TypedMessage<Example58> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example58): Example58 { m_innerCopyFrom(src); return this }
    public func clone(): Example58 { return Example58().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example58() }
    public static func fromBytes(src: BytesReader) { let m = Example58(); m.unpack(src); m }
}

public class A58 <: MessageLite & TypedMessage<A58> {
    public let kind: RepeatedField<Kind58>

    public init(
        kind!: Array<Kind58> = []
    ) {
        this.kind = RepeatedField<Kind58>(kind)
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

    public func copyFrom(src: A58): A58 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A58 {
        return A58().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind58.parse(_s.parseInt32())) } } else { s_add(kind, Kind58.parse(src.parseInt32())) }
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

    public static func empty() { A58() }
    public static func fromBytes(src: BytesReader) { let _x = A58(); _x.unpack(src); _x }
}

public class Person59 <: MessageLite & TypedMessage<Person59> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone59>
    public let socialAccounts: RepeatedMessage<SocialAccount59>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone59> = [],
        socialAccounts!: Array<SocialAccount59> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone59>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount59>(socialAccounts)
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

    public func copyFrom(src: Person59): Person59 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person59 {
        return Person59().copyFrom(this)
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

    public static func empty() { Person59() }
    public static func fromBytes(src: BytesReader) { let _x = Person59(); _x.unpack(src); _x }
}

public class Phone59 <: MessageLite & TypedMessage<Phone59> {
    private var p_phoneType: PhoneType59
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType59 = PhoneType59.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType59 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType59.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone59): Phone59 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone59 {
        return Phone59().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType59.parse(src.parseInt32())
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

    public static func empty() { Phone59() }
    public static func fromBytes(src: BytesReader) { let _x = Phone59(); _x.unpack(src); _x }
}

public class SocialAccount59 <: MessageLite & TypedMessage<SocialAccount59> {
    private var p_account: SocialAccount59_Oneof_Account

    public init(
        account!: SocialAccount59_Oneof_Account = SocialAccount59_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount59_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount59_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount59_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount59): SocialAccount59 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount59 {
        return SocialAccount59().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount59_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount59_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount59() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount59(); _x.unpack(src); _x }
}

public enum SocialAccount59_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount59_Oneof_Account {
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

public enum Example59_Kind59 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example59_Kind59 { A }

    public static func parse(value: Int32): Example59_Kind59 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example59_Kind59", value)
        }
    }
}

public class Example59 <: MessageLite & TypedMessage<Example59> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example59): Example59 { m_innerCopyFrom(src); return this }
    public func clone(): Example59 { return Example59().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example59() }
    public static func fromBytes(src: BytesReader) { let m = Example59(); m.unpack(src); m }
}

public class A59 <: MessageLite & TypedMessage<A59> {
    public let kind: RepeatedField<Kind59>

    public init(
        kind!: Array<Kind59> = []
    ) {
        this.kind = RepeatedField<Kind59>(kind)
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

    public func copyFrom(src: A59): A59 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A59 {
        return A59().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind59.parse(_s.parseInt32())) } } else { s_add(kind, Kind59.parse(src.parseInt32())) }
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

    public static func empty() { A59() }
    public static func fromBytes(src: BytesReader) { let _x = A59(); _x.unpack(src); _x }
}

public class Person510 <: MessageLite & TypedMessage<Person510> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone510>
    public let socialAccounts: RepeatedMessage<SocialAccount510>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone510> = [],
        socialAccounts!: Array<SocialAccount510> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone510>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount510>(socialAccounts)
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

    public func copyFrom(src: Person510): Person510 {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person510 {
        return Person510().copyFrom(this)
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

    public static func empty() { Person510() }
    public static func fromBytes(src: BytesReader) { let _x = Person510(); _x.unpack(src); _x }
}

public class Phone510 <: MessageLite & TypedMessage<Phone510> {
    private var p_phoneType: PhoneType510
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType510 = PhoneType510.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType510 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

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
        p_phoneType = PhoneType510.empty()
        p_phoneNumber = ""
    }

    public func copyFrom(src: Phone510): Phone510 {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone510 {
        return Phone510().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType510.parse(src.parseInt32())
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

    public static func empty() { Phone510() }
    public static func fromBytes(src: BytesReader) { let _x = Phone510(); _x.unpack(src); _x }
}

public class SocialAccount510 <: MessageLite & TypedMessage<SocialAccount510> {
    private var p_account: SocialAccount510_Oneof_Account

    public init(
        account!: SocialAccount510_Oneof_Account = SocialAccount510_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount510_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount510_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount510_Oneof_Account.WECHAT(_v); markDirty() } }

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

    public func copyFrom(src: SocialAccount510): SocialAccount510 {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount510 {
        return SocialAccount510().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount510_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount510_Oneof_Account.WECHAT(src.parseString())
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

    public static func empty() { SocialAccount510() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount510(); _x.unpack(src); _x }
}

public enum SocialAccount510_Oneof_Account <: OneofGroup {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount510_Oneof_Account {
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

public enum Example510_Kind510 {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example510_Kind510 { A }

    public static func parse(value: Int32): Example510_Kind510 {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example510_Kind510", value)
        }
    }
}

public class Example510 <: MessageLite & TypedMessage<Example510> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public func copyFrom(src: Example510): Example510 { m_innerCopyFrom(src); return this }
    public func clone(): Example510 { return Example510().copyFrom(this) }
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack(out: BytesWriter): Unit { m_unknown(out) }

    public static func empty() { Example510() }
    public static func fromBytes(src: BytesReader) { let m = Example510(); m.unpack(src); m }
}

public class A510 <: MessageLite & TypedMessage<A510> {
    public let kind: RepeatedField<Kind510>

    public init(
        kind!: Array<Kind510> = []
    ) {
        this.kind = RepeatedField<Kind510>(kind)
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

    public func copyFrom(src: A510): A510 {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A510 {
        return A510().copyFrom(this)
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind510.parse(_s.parseInt32())) } } else { s_add(kind, Kind510.parse(src.parseInt32())) }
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

    public static func empty() { A510() }
    public static func fromBytes(src: BytesReader) { let _x = A510(); _x.unpack(src); _x }
}

public enum PhoneType51 {
    MOBILE510 | HOME151 | WORK251

    public func value(): Int32 {
        match(this) {
            case MOBILE510 => 0
            case HOME151 => 1
            case WORK251 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE510 => true case _ => false } }

    public static func empty(): PhoneType51 { MOBILE510 }

    public static func parse(value: Int32): PhoneType51 {
        match(value) {
            case 0 => MOBILE510
            case 1 => HOME151
            case 2 => WORK251
            case _ => throw InvalidEnumValueException("PhoneType51", value)
        }
    }
}

public enum Kind51 {
    KA51

    public func value(): Int32 {
        match(this) {
            case KA51 => 0
        }
    }

    public func isEmpty() { match (this) { case KA51 => true case _ => false } }

    public static func empty(): Kind51 { KA51 }

    public static func parse(value: Int32): Kind51 {
        match(value) {
            case 0 => KA51
            case _ => throw InvalidEnumValueException("Kind51", value)
        }
    }
}

public enum PhoneType52 {
    MOBILE520 | HOME152 | WORK252

    public func value(): Int32 {
        match(this) {
            case MOBILE520 => 0
            case HOME152 => 1
            case WORK252 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE520 => true case _ => false } }

    public static func empty(): PhoneType52 { MOBILE520 }

    public static func parse(value: Int32): PhoneType52 {
        match(value) {
            case 0 => MOBILE520
            case 1 => HOME152
            case 2 => WORK252
            case _ => throw InvalidEnumValueException("PhoneType52", value)
        }
    }
}

public enum Kind52 {
    KA52

    public func value(): Int32 {
        match(this) {
            case KA52 => 0
        }
    }

    public func isEmpty() { match (this) { case KA52 => true case _ => false } }

    public static func empty(): Kind52 { KA52 }

    public static func parse(value: Int32): Kind52 {
        match(value) {
            case 0 => KA52
            case _ => throw InvalidEnumValueException("Kind52", value)
        }
    }
}

public enum PhoneType53 {
    MOBILE530 | HOME153 | WORK253

    public func value(): Int32 {
        match(this) {
            case MOBILE530 => 0
            case HOME153 => 1
            case WORK253 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE530 => true case _ => false } }

    public static func empty(): PhoneType53 { MOBILE530 }

    public static func parse(value: Int32): PhoneType53 {
        match(value) {
            case 0 => MOBILE530
            case 1 => HOME153
            case 2 => WORK253
            case _ => throw InvalidEnumValueException("PhoneType53", value)
        }
    }
}

public enum Kind53 {
    KA53

    public func value(): Int32 {
        match(this) {
            case KA53 => 0
        }
    }

    public func isEmpty() { match (this) { case KA53 => true case _ => false } }

    public static func empty(): Kind53 { KA53 }

    public static func parse(value: Int32): Kind53 {
        match(value) {
            case 0 => KA53
            case _ => throw InvalidEnumValueException("Kind53", value)
        }
    }
}

public enum PhoneType54 {
    MOBILE540 | HOME154 | WORK254

    public func value(): Int32 {
        match(this) {
            case MOBILE540 => 0
            case HOME154 => 1
            case WORK254 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE540 => true case _ => false } }

    public static func empty(): PhoneType54 { MOBILE540 }

    public static func parse(value: Int32): PhoneType54 {
        match(value) {
            case 0 => MOBILE540
            case 1 => HOME154
            case 2 => WORK254
            case _ => throw InvalidEnumValueException("PhoneType54", value)
        }
    }
}

public enum Kind54 {
    KA54

    public func value(): Int32 {
        match(this) {
            case KA54 => 0
        }
    }

    public func isEmpty() { match (this) { case KA54 => true case _ => false } }

    public static func empty(): Kind54 { KA54 }

    public static func parse(value: Int32): Kind54 {
        match(value) {
            case 0 => KA54
            case _ => throw InvalidEnumValueException("Kind54", value)
        }
    }
}

public enum PhoneType55 {
    MOBILE550 | HOME155 | WORK255

    public func value(): Int32 {
        match(this) {
            case MOBILE550 => 0
            case HOME155 => 1
            case WORK255 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE550 => true case _ => false } }

    public static func empty(): PhoneType55 { MOBILE550 }

    public static func parse(value: Int32): PhoneType55 {
        match(value) {
            case 0 => MOBILE550
            case 1 => HOME155
            case 2 => WORK255
            case _ => throw InvalidEnumValueException("PhoneType55", value)
        }
    }
}

public enum Kind55 {
    KA55

    public func value(): Int32 {
        match(this) {
            case KA55 => 0
        }
    }

    public func isEmpty() { match (this) { case KA55 => true case _ => false } }

    public static func empty(): Kind55 { KA55 }

    public static func parse(value: Int32): Kind55 {
        match(value) {
            case 0 => KA55
            case _ => throw InvalidEnumValueException("Kind55", value)
        }
    }
}

public enum PhoneType56 {
    MOBILE560 | HOME156 | WORK256

    public func value(): Int32 {
        match(this) {
            case MOBILE560 => 0
            case HOME156 => 1
            case WORK256 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE560 => true case _ => false } }

    public static func empty(): PhoneType56 { MOBILE560 }

    public static func parse(value: Int32): PhoneType56 {
        match(value) {
            case 0 => MOBILE560
            case 1 => HOME156
            case 2 => WORK256
            case _ => throw InvalidEnumValueException("PhoneType56", value)
        }
    }
}

public enum Kind56 {
    KA56

    public func value(): Int32 {
        match(this) {
            case KA56 => 0
        }
    }

    public func isEmpty() { match (this) { case KA56 => true case _ => false } }

    public static func empty(): Kind56 { KA56 }

    public static func parse(value: Int32): Kind56 {
        match(value) {
            case 0 => KA56
            case _ => throw InvalidEnumValueException("Kind56", value)
        }
    }
}

public enum PhoneType57 {
    MOBILE570 | HOME157 | WORK257

    public func value(): Int32 {
        match(this) {
            case MOBILE570 => 0
            case HOME157 => 1
            case WORK257 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE570 => true case _ => false } }

    public static func empty(): PhoneType57 { MOBILE570 }

    public static func parse(value: Int32): PhoneType57 {
        match(value) {
            case 0 => MOBILE570
            case 1 => HOME157
            case 2 => WORK257
            case _ => throw InvalidEnumValueException("PhoneType57", value)
        }
    }
}

public enum Kind57 {
    KA57

    public func value(): Int32 {
        match(this) {
            case KA57 => 0
        }
    }

    public func isEmpty() { match (this) { case KA57 => true case _ => false } }

    public static func empty(): Kind57 { KA57 }

    public static func parse(value: Int32): Kind57 {
        match(value) {
            case 0 => KA57
            case _ => throw InvalidEnumValueException("Kind57", value)
        }
    }
}

public enum PhoneType58 {
    MOBILE580 | HOME158 | WORK258

    public func value(): Int32 {
        match(this) {
            case MOBILE580 => 0
            case HOME158 => 1
            case WORK258 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE580 => true case _ => false } }

    public static func empty(): PhoneType58 { MOBILE580 }

    public static func parse(value: Int32): PhoneType58 {
        match(value) {
            case 0 => MOBILE580
            case 1 => HOME158
            case 2 => WORK258
            case _ => throw InvalidEnumValueException("PhoneType58", value)
        }
    }
}

public enum Kind58 {
    KA58

    public func value(): Int32 {
        match(this) {
            case KA58 => 0
        }
    }

    public func isEmpty() { match (this) { case KA58 => true case _ => false } }

    public static func empty(): Kind58 { KA58 }

    public static func parse(value: Int32): Kind58 {
        match(value) {
            case 0 => KA58
            case _ => throw InvalidEnumValueException("Kind58", value)
        }
    }
}

public enum PhoneType59 {
    MOBILE590 | HOME159 | WORK259

    public func value(): Int32 {
        match(this) {
            case MOBILE590 => 0
            case HOME159 => 1
            case WORK259 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE590 => true case _ => false } }

    public static func empty(): PhoneType59 { MOBILE590 }

    public static func parse(value: Int32): PhoneType59 {
        match(value) {
            case 0 => MOBILE590
            case 1 => HOME159
            case 2 => WORK259
            case _ => throw InvalidEnumValueException("PhoneType59", value)
        }
    }
}

public enum Kind59 {
    KA59

    public func value(): Int32 {
        match(this) {
            case KA59 => 0
        }
    }

    public func isEmpty() { match (this) { case KA59 => true case _ => false } }

    public static func empty(): Kind59 { KA59 }

    public static func parse(value: Int32): Kind59 {
        match(value) {
            case 0 => KA59
            case _ => throw InvalidEnumValueException("Kind59", value)
        }
    }
}

public enum PhoneType510 {
    MOBILE5100 | HOME1510 | WORK2510

    public func value(): Int32 {
        match(this) {
            case MOBILE5100 => 0
            case HOME1510 => 1
            case WORK2510 => 2
        }
    }

    public func isEmpty() { match (this) { case MOBILE5100 => true case _ => false } }

    public static func empty(): PhoneType510 { MOBILE5100 }

    public static func parse(value: Int32): PhoneType510 {
        match(value) {
            case 0 => MOBILE5100
            case 1 => HOME1510
            case 2 => WORK2510
            case _ => throw InvalidEnumValueException("PhoneType510", value)
        }
    }
}

public enum Kind510 {
    KA510

    public func value(): Int32 {
        match(this) {
            case KA510 => 0
        }
    }

    public func isEmpty() { match (this) { case KA510 => true case _ => false } }

    public static func empty(): Kind510 { KA510 }

    public static func parse(value: Int32): Kind510 {
        match(value) {
            case 0 => KA510
            case _ => throw InvalidEnumValueException("Kind510", value)
        }
    }
}
