package p0

import std.collection.*
import protobuf.*

public class Person <: MessageLite & TypedMessage<Person> {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String
    public let phones: RepeatedMessage<Phone>
    public let socialAccounts: RepeatedMessage<SocialAccount>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: Array<Phone> = [],
        socialAccounts!: Array<SocialAccount> = [],
        associates!: Array<(String, String)> = []
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
        this.phones = RepeatedMessage<Phone>(phones)
        this.socialAccounts = RepeatedMessage<SocialAccount>(socialAccounts)
        this.associates = MapField<String, String>(associates)
        m_init()
    }

    public init(src: Person__Builder) {
        this.p_name = src.name
        this.p_id = src.id
        this.p_email = src.email
        this.phones = RepeatedMessage<Phone>(src.phones)
        this.socialAccounts = RepeatedMessage<SocialAccount>(src.socialAccounts)
        this.associates = MapField<String, String>(src.associates)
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

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (!p_name.isEmpty()) { _x.write(p_name.hashCode()) }
        if (p_id != 0) { _x.write(p_id) }
        if (!p_email.isEmpty()) { _x.write(p_email.hashCode()) }
        if (!phones.isEmpty()) { _x.write(phones.hashCode()) }
        if (!socialAccounts.isEmpty()) { _x.write(socialAccounts.hashCode()) }
        if (!associates.isEmpty()) { _x.write(associates.hashCode()) }
        return _x.finish()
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

    public operator func !=(src: Person): Bool { !(this == src) }
    public operator func ==(src: Person): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields &&
        p_name == src.p_name && p_id == src.p_id && p_email == src.p_email && phones == src.phones &&
        socialAccounts == src.socialAccounts && associates == src.associates
    }

    public func mergeFrom(src: Person): Unit {
        if (!src.p_name.isEmpty()) { p_name = src.p_name }
        if (src.p_id != 0) { p_id = src.p_id }
        if (!src.p_email.isEmpty()) { p_email = src.p_email }
        if (!src.phones.isEmpty()) { phones.appendAll(src.phones) }
        if (!src.socialAccounts.isEmpty()) { socialAccounts.appendAll(src.socialAccounts) }
        if (!src.associates.isEmpty()) { associates.putAll(src.associates) }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
    }

    public func copyFrom(src: Person): Person {
        p_name = src.p_name
        p_id = src.p_id
        p_email = src.p_email
        phones.copyFrom(src.phones)
        socialAccounts.copyFrom(src.socialAccounts)
        associates.copyFrom(src.associates)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Person {
        return Person().copyFrom(this)
    }

    public func unpack<T>(src: T): Unit where T <: BytesReader {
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

    public func pack<T>(out: T): Unit where T <: BytesWriter {
        if (!p_name.isEmpty()) { out.append(10); out.packBin(p_name) }
        if (p_id != 0) { out.append(16); out.packVarint(p_id) }
        if (!p_email.isEmpty()) { out.append(26); out.packBin(p_email) }
        if (!phones.isEmpty()) { for (_i in phones) { out.append(34); out.packVarint(_i.size); _i.pack(out) } }
        if (!socialAccounts.isEmpty()) { for (_i in socialAccounts) { out.append(42); out.packVarint(_i.size); _i.pack(out) } }
        if (!associates.isEmpty()) { for ((_k, _v) in associates) { out.append(50); var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; out.packVarint(_s); if (!_k.isEmpty()) { out.append(10); out.packBin(_k) }; if (!_v.isEmpty()) { out.append(18); out.packBin(_v) } } }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (!p_name.isEmpty()) { _x.append("name", p_name) }
        if (p_id != 0) { _x.append("id", p_id) }
        if (!p_email.isEmpty()) { _x.append("email", p_email) }
        if (!phones.isEmpty()) { _x.append("phones", phones) }
        if (!socialAccounts.isEmpty()) { _x.append("socialAccounts", socialAccounts) }
        if (!associates.isEmpty()) { _x.append("associates", associates) }
        return _x.done().toString()
    }

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { Person() }
    public static func newBuilder() { Person__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = Person(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = Person(); _x.unpack(src); _x }
}

public class Person__Builder {
    public var name: String = ""
    public func setName(name: String) { this.name = name; return this }

    public var id: Int32 = Int32(0)
    public func setId(id: Int32) { this.id = id; return this }

    public var email: String = ""
    public func setEmail(email: String) { this.email = email; return this }

    public var phones: Array<Phone> = []
    public func setPhones(phones: Array<Phone>) { this.phones = phones; return this }

    public var socialAccounts: Array<SocialAccount> = []
    public func setSocialAccounts(socialAccounts: Array<SocialAccount>) { this.socialAccounts = socialAccounts; return this }

    public var associates: Array<(String, String)> = []
    public func setAssociates(associates: Array<(String, String)>) { this.associates = associates; return this }

    public func build() { Person(this) }
}

public class Phone <: MessageLite & TypedMessage<Phone> {
    private var p_phoneType: PhoneType0
    private var p_phoneNumber: String

    public init(
        phoneType!: PhoneType0 = PhoneType0.empty(),
        phoneNumber!: String = ""
    ) {
        this.p_phoneType = phoneType
        this.p_phoneNumber = phoneNumber
        m_init()
    }

    public init(src: Phone__Builder) {
        this.p_phoneType = src.phoneType
        this.p_phoneNumber = src.phoneNumber
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public mut prop phoneType: PhoneType0 { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType.isEmpty()) { _x += 1 + varintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (!p_phoneType.isEmpty()) { _x.write(p_phoneType.hashCode()) }
        if (!p_phoneNumber.isEmpty()) { _x.write(p_phoneNumber.hashCode()) }
        return _x.finish()
    }

    protected func m_isEmpty(): Bool {
        p_phoneType.isEmpty() && p_phoneNumber.isEmpty()
    }

    protected func m_clear(): Unit {
        p_phoneType = PhoneType0.empty()
        p_phoneNumber = ""
    }

    public operator func !=(src: Phone): Bool { !(this == src) }
    public operator func ==(src: Phone): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields &&
        p_phoneType == src.p_phoneType && p_phoneNumber == src.p_phoneNumber
    }

    public func mergeFrom(src: Phone): Unit {
        if (!src.p_phoneType.isEmpty()) { p_phoneType = src.p_phoneType }
        if (!src.p_phoneNumber.isEmpty()) { p_phoneNumber = src.p_phoneNumber }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
    }

    public func copyFrom(src: Phone): Phone {
        p_phoneType = src.p_phoneType
        p_phoneNumber = src.p_phoneNumber
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): Phone {
        return Phone().copyFrom(this)
    }

    public func unpack<T>(src: T): Unit where T <: BytesReader {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => p_phoneType = PhoneType0.parse(src.parseInt32())
                case 2 => p_phoneNumber = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack<T>(out: T): Unit where T <: BytesWriter {
        if (!p_phoneType.isEmpty()) { out.append(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { out.append(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (!p_phoneType.isEmpty()) { _x.append("phoneType", p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x.append("phoneNumber", p_phoneNumber) }
        return _x.done().toString()
    }

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { Phone() }
    public static func newBuilder() { Phone__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = Phone(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = Phone(); _x.unpack(src); _x }
}

public class Phone__Builder {
    public var phoneType: PhoneType0 = PhoneType0.empty()
    public func setPhoneType(phoneType: PhoneType0) { this.phoneType = phoneType; return this }

    public var phoneNumber: String = ""
    public func setPhoneNumber(phoneNumber: String) { this.phoneNumber = phoneNumber; return this }

    public func build() { Phone(this) }
}

public class SocialAccount <: MessageLite & TypedMessage<SocialAccount> {
    private var p_account: SocialAccount_Oneof_Account

    public init(
        account!: SocialAccount_Oneof_Account = SocialAccount_Oneof_Account.None
    ) {
        this.p_account = account
        m_init()
    }

    public init(src: SocialAccount__Builder) {
        this.p_account = src.account
        m_init()
    }

    private func m_init() {
        m_init(p_account)
        m_innerInit()
    }

    public mut prop account: SocialAccount_Oneof_Account { get() { p_account } set(_v) { m_assign(p_account, _v); p_account = _v; markDirty() } }

    public prop hasQq: Bool { get() { match(p_account) { case QQ(_) => true case _ => false } } }
    public mut prop qq: String { get() { match (p_account) { case QQ(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount_Oneof_Account.QQ(_v); markDirty() } }

    public prop hasWechat: Bool { get() { match(p_account) { case WECHAT(_) => true case _ => false } } }
    public mut prop wechat: String { get() { match (p_account) { case WECHAT(_v) => _v case _ => throw UnexpectedOneofException() } } set(_v) { m_assign(p_account); p_account = SocialAccount_Oneof_Account.WECHAT(_v); markDirty() } }

    protected func m_size(): Int64 {
        var _x = 0
        match (p_account) {
            case QQ(_v) => _x += 1 + binSize(_v)
            case WECHAT(_v) => _x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (!p_account.isEmpty()) { _x.write(p_account.hashCode()) }
        return _x.finish()
    }

    protected func m_isEmpty(): Bool {
        p_account.isEmpty()
    }

    protected func m_clear(): Unit {
        m_assign(p_account); p_account = None
    }

    public operator func !=(src: SocialAccount): Bool { !(this == src) }
    public operator func ==(src: SocialAccount): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields &&
        p_account == src.p_account
    }

    public func mergeFrom(src: SocialAccount): Unit {
        if (!src.p_account.isEmpty()) { account = src.p_account.clone() }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
    }

    public func copyFrom(src: SocialAccount): SocialAccount {
        m_assign(p_account); p_account = m_init(src.p_account.clone())
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): SocialAccount {
        return SocialAccount().copyFrom(this)
    }

    public func unpack<T>(src: T): Unit where T <: BytesReader {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => account = SocialAccount_Oneof_Account.QQ(src.parseString())
                case 2 => account = SocialAccount_Oneof_Account.WECHAT(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack<T>(out: T): Unit where T <: BytesWriter {
        match (p_account) {
            case QQ(_v) => out.append(10); out.packBin(_v)
            case WECHAT(_v) => out.append(18); out.packBin(_v)
            case _ => ()
        }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (!p_account.isEmpty()) { _x.append(p_account.which(), p_account) }
        return _x.done().toString()
    }

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { SocialAccount() }
    public static func newBuilder() { SocialAccount__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = SocialAccount(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount(); _x.unpack(src); _x }
}

public class SocialAccount__Builder {
    public var account = SocialAccount_Oneof_Account.None
    public func setAccount(account: SocialAccount_Oneof_Account) { this.account = account; return this }

    public func build() { SocialAccount(this) }
}

public enum SocialAccount_Oneof_Account <: OneofGroup & Equatable<SocialAccount_Oneof_Account> {
    QQ(String) | WECHAT(String) | None

    public func clone(): SocialAccount_Oneof_Account {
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

    public operator func !=(that: SocialAccount_Oneof_Account): Bool { !(this == that) }
    public operator func ==(that: SocialAccount_Oneof_Account): Bool {
        match ((this, that)) {
            case (QQ(v1), QQ(v2)) => v1 == v2
            case (WECHAT(v1), WECHAT(v2)) => v1 == v2
            case (None, None) => true
            case _ => false
        }
    }

    public func toString() {
        match (this) {
            case QQ(v) => "\"${v}\""
            case WECHAT(v) => "\"${v}\""
            case None => ""
        }
    }

    public func hashCode(): Int64 {
        match (this) {
            case QQ(v) => v.hashCode()
            case WECHAT(v) => v.hashCode()
            case None => 0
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

public enum Example_Kind <: Enum<Example_Kind> {
    A

    public func value(): Int32 {
        match(this) {
            case A => 0
        }
    }

    public func toString(): String {
        match(this) {
            case A => "A"
        }
    }

    public operator func==(value: Example_Kind) {
        match((this, value)) {
            case (A, A) => true
            case _ => false
        }
    }

    public func isEmpty() { match (this) { case A => true case _ => false } }

    public static func empty(): Example_Kind { A }

    public static func parse(value: Int32): Example_Kind {
        match(value) {
            case 0 => A
            case _ => throw InvalidEnumValueException("Example_Kind", value)
        }
    }

    public static func parse(value: String): Example_Kind {
        match(value) {
            case "A" => A
            case _ => throw UnmatchedEnumStringException("Example_Kind", value)
        }
    }
}

public class Example <: MessageLite & TypedMessage<Example> {
    public init() { m_innerInit() }
    protected func m_size(): Int64 { 0 }
    protected func m_hashCode(): Int64 { 0 }
    protected func m_isEmpty(): Bool { true }
    protected func m_clear(): Unit { }
    public operator func !=(src: Example): Bool { !(this == src) }
    public operator func ==(src: Example): Bool { hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields }
    public func mergeFrom(src: Example): Unit { if(!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) } }
    public func copyFrom(src: Example): Example { m_innerCopyFrom(src); return this }
    public func clone(): Example { return Example().copyFrom(this) }
    public func unpack<T>(src: T): Unit where T <: BytesReader { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    public func pack<T>(out: T): Unit where T <: BytesWriter { m_unknown(out) }
    public func toString(): String { "{}" }
    public func packi(out: BytesWriter) { pack(out) }
    public func unpacki(src: BytesReader) { unpack(src) }

    public static func empty() { Example() }
    public static func fromBytes(src: Collection<Byte>) { let m = Example(); m.unpack(src); m }
    public static func fromBytes(src: BytesReader) { let m = Example(); m.unpack(src); m }
}

public class A <: MessageLite & TypedMessage<A> {
    public let kind: RepeatedField<Kind>

    public init(
        kind!: Array<Kind> = []
    ) {
        this.kind = RepeatedField<Kind>(kind)
        m_init()
    }

    public init(src: A__Builder) {
        this.kind = RepeatedField<Kind>(src.kind)
        m_init()
    }

    private func m_init() {
        m_init(kind)
        m_innerInit()
    }

    protected func m_size(): Int64 {
        var _x = 0
        if (!kind.isEmpty()) { var _s = 0; for (_i in kind) { _s += varintSize(_i) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    protected func m_hashCode(): Int64 {
        var _x = DefaultHasher()
        if (!kind.isEmpty()) { _x.write(kind.hashCode()) }
        return _x.finish()
    }

    protected func m_isEmpty(): Bool {
        kind.isEmpty()
    }

    protected func m_clear(): Unit {
        kind.clear()
    }

    public operator func !=(src: A): Bool { !(this == src) }
    public operator func ==(src: A): Bool {
        hashCode() == src.hashCode() && size == src.size && unknownFields == src.unknownFields && kind == src.kind
    }

    public func mergeFrom(src: A): Unit {
        if (!src.kind.isEmpty()) { kind.appendAll(src.kind) }
        if (!src.unknownFields.isEmpty()) { unknownFields.appendAll(src.unknownFields) }
        markDirty()
    }

    public func copyFrom(src: A): A {
        kind.copyFrom(src.kind)
        m_innerCopyFrom(src)
        return this
    }

    public func clone(): A {
        return A().copyFrom(this)
    }

    public func unpack<T>(src: T): Unit where T <: BytesReader {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(kind, Kind.parse(_s.parseInt32())) } } else { s_add(kind, Kind.parse(src.parseInt32())) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack<T>(out: T): Unit where T <: BytesWriter {
        if (!kind.isEmpty()) { out.append(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    public func toString(): String {
        var _x = StructPrinter()
        if (!kind.isEmpty()) { _x.append("kind", kind) }
        return _x.done().toString()
    }

    public func packi(out: BytesWriter) { match (out) { case _x: SimpleWriter => pack(_x) case _ => pack(out) } }
    public func unpacki(src: BytesReader) { match (src) { case _x: SimpleReader => unpack(_x) case _ => unpack(src) } }

    public static func empty() { A() }
    public static func newBuilder() { A__Builder() }
    public static func fromBytes(src: Collection<Byte>) { let _x = A(); _x.unpack(src); _x }
    public static func fromBytes(src: BytesReader) { let _x = A(); _x.unpack(src); _x }
}

public class A__Builder {
    public var kind: Array<Kind> = []
    public func setKind(kind: Array<Kind>) { this.kind = kind; return this }

    public func build() { A(this) }
}

public enum PhoneType0 <: Enum<PhoneType0> {
    MOBILE0 | HOME1 | WORK2

    public func value(): Int32 {
        match(this) {
            case MOBILE0 => 0
            case HOME1 => 1
            case WORK2 => 2
        }
    }

    public func toString(): String {
        match(this) {
            case MOBILE0 => "MOBILE0"
            case HOME1 => "HOME1"
            case WORK2 => "WORK2"
        }
    }

    public operator func==(value: PhoneType0) {
        match((this, value)) {
            case (MOBILE0, MOBILE0) => true
            case (HOME1, HOME1) => true
            case (WORK2, WORK2) => true
            case _ => false
        }
    }

    public func isEmpty() { match (this) { case MOBILE0 => true case _ => false } }

    public static func empty(): PhoneType0 { MOBILE0 }

    public static func parse(value: Int32): PhoneType0 {
        match(value) {
            case 0 => MOBILE0
            case 1 => HOME1
            case 2 => WORK2
            case _ => throw InvalidEnumValueException("PhoneType0", value)
        }
    }

    public static func parse(value: String): PhoneType0 {
        match(value) {
            case "MOBILE0" => MOBILE0
            case "HOME1" => HOME1
            case "WORK2" => WORK2
            case _ => throw UnmatchedEnumStringException("PhoneType0", value)
        }
    }
}

public enum Kind <: Enum<Kind> {
    KA

    public func value(): Int32 {
        match(this) {
            case KA => 0
        }
    }

    public func toString(): String {
        match(this) {
            case KA => "KA"
        }
    }

    public operator func==(value: Kind) {
        match((this, value)) {
            case (KA, KA) => true
            case _ => false
        }
    }

    public func isEmpty() { match (this) { case KA => true case _ => false } }

    public static func empty(): Kind { KA }

    public static func parse(value: Int32): Kind {
        match(value) {
            case 0 => KA
            case _ => throw InvalidEnumValueException("Kind", value)
        }
    }

    public static func parse(value: String): Kind {
        match(value) {
            case "KA" => KA
            case _ => throw UnmatchedEnumStringException("Kind", value)
        }
    }
}
