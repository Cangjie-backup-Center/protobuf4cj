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
        phoneType!: PhoneType31 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone31() }
    public static func fromBytes(src: BytesReader) { let _x = Phone31(); _x.unpack(src); _x }
}

public class SocialAccount31 <: MessageLite & TypedMessage<SocialAccount31> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount31() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount31(); _x.unpack(src); _x }
}

public type Example31_Kind31 = Int32
public const Example31_Kind31__A: Example31_Kind31 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType32 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone32() }
    public static func fromBytes(src: BytesReader) { let _x = Phone32(); _x.unpack(src); _x }
}

public class SocialAccount32 <: MessageLite & TypedMessage<SocialAccount32> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount32() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount32(); _x.unpack(src); _x }
}

public type Example32_Kind32 = Int32
public const Example32_Kind32__A: Example32_Kind32 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType33 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone33() }
    public static func fromBytes(src: BytesReader) { let _x = Phone33(); _x.unpack(src); _x }
}

public class SocialAccount33 <: MessageLite & TypedMessage<SocialAccount33> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount33() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount33(); _x.unpack(src); _x }
}

public type Example33_Kind33 = Int32
public const Example33_Kind33__A: Example33_Kind33 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType34 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone34() }
    public static func fromBytes(src: BytesReader) { let _x = Phone34(); _x.unpack(src); _x }
}

public class SocialAccount34 <: MessageLite & TypedMessage<SocialAccount34> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount34() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount34(); _x.unpack(src); _x }
}

public type Example34_Kind34 = Int32
public const Example34_Kind34__A: Example34_Kind34 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType35 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone35() }
    public static func fromBytes(src: BytesReader) { let _x = Phone35(); _x.unpack(src); _x }
}

public class SocialAccount35 <: MessageLite & TypedMessage<SocialAccount35> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount35() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount35(); _x.unpack(src); _x }
}

public type Example35_Kind35 = Int32
public const Example35_Kind35__A: Example35_Kind35 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType36 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone36() }
    public static func fromBytes(src: BytesReader) { let _x = Phone36(); _x.unpack(src); _x }
}

public class SocialAccount36 <: MessageLite & TypedMessage<SocialAccount36> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount36() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount36(); _x.unpack(src); _x }
}

public type Example36_Kind36 = Int32
public const Example36_Kind36__A: Example36_Kind36 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType37 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone37() }
    public static func fromBytes(src: BytesReader) { let _x = Phone37(); _x.unpack(src); _x }
}

public class SocialAccount37 <: MessageLite & TypedMessage<SocialAccount37> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount37() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount37(); _x.unpack(src); _x }
}

public type Example37_Kind37 = Int32
public const Example37_Kind37__A: Example37_Kind37 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType38 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone38() }
    public static func fromBytes(src: BytesReader) { let _x = Phone38(); _x.unpack(src); _x }
}

public class SocialAccount38 <: MessageLite & TypedMessage<SocialAccount38> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount38() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount38(); _x.unpack(src); _x }
}

public type Example38_Kind38 = Int32
public const Example38_Kind38__A: Example38_Kind38 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType39 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone39() }
    public static func fromBytes(src: BytesReader) { let _x = Phone39(); _x.unpack(src); _x }
}

public class SocialAccount39 <: MessageLite & TypedMessage<SocialAccount39> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount39() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount39(); _x.unpack(src); _x }
}

public type Example39_Kind39 = Int32
public const Example39_Kind39__A: Example39_Kind39 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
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
        phoneType!: PhoneType310 = -1,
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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    public static func empty() { Phone310() }
    public static func fromBytes(src: BytesReader) { let _x = Phone310(); _x.unpack(src); _x }
}

public class SocialAccount310 <: MessageLite & TypedMessage<SocialAccount310> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    private func m_init() {
        m_innerInit()
    }

    public func hasQq(): Bool { accountCase_ == 1 }
    public func getQq(): String {
        if (accountCase_ == 1 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setQq(v: String): Unit { accountCase_ = 1; account_ = v }

    public func hasWechat(): Bool { accountCase_ == 2 }
    public func getWechat(): String {
        if (accountCase_ == 2 && account_ is String) {
            (account_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setWechat(v: String): Unit { accountCase_ = 2; account_ = v }

    public func isSetAccount(): Bool{ accountCase_!=0 }
    public func clearAccount(): Unit{ accountCase_=0; account_=() }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag()
            match (_x[0]) {
                case 1 => setQq(src.parseString())
                case 2 => setWechat(src.parseString())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    public static func empty() { SocialAccount310() }
    public static func fromBytes(src: BytesReader) { let _x = SocialAccount310(); _x.unpack(src); _x }
}

public type Example310_Kind310 = Int32
public const Example310_Kind310__A: Example310_Kind310 = 0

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

    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    public static func empty() { A310() }
    public static func fromBytes(src: BytesReader) { let _x = A310(); _x.unpack(src); _x }
}

public type PhoneType31 = Int32
public const PhoneType31__MOBILE310: PhoneType31 = 0
public const PhoneType31__HOME131: PhoneType31 = 1
public const PhoneType31__WORK231: PhoneType31 = 2

public type Kind31 = Int32
public const Kind31__KA31: Kind31 = 0

public type PhoneType32 = Int32
public const PhoneType32__MOBILE320: PhoneType32 = 0
public const PhoneType32__HOME132: PhoneType32 = 1
public const PhoneType32__WORK232: PhoneType32 = 2

public type Kind32 = Int32
public const Kind32__KA32: Kind32 = 0

public type PhoneType33 = Int32
public const PhoneType33__MOBILE330: PhoneType33 = 0
public const PhoneType33__HOME133: PhoneType33 = 1
public const PhoneType33__WORK233: PhoneType33 = 2

public type Kind33 = Int32
public const Kind33__KA33: Kind33 = 0

public type PhoneType34 = Int32
public const PhoneType34__MOBILE340: PhoneType34 = 0
public const PhoneType34__HOME134: PhoneType34 = 1
public const PhoneType34__WORK234: PhoneType34 = 2

public type Kind34 = Int32
public const Kind34__KA34: Kind34 = 0

public type PhoneType35 = Int32
public const PhoneType35__MOBILE350: PhoneType35 = 0
public const PhoneType35__HOME135: PhoneType35 = 1
public const PhoneType35__WORK235: PhoneType35 = 2

public type Kind35 = Int32
public const Kind35__KA35: Kind35 = 0

public type PhoneType36 = Int32
public const PhoneType36__MOBILE360: PhoneType36 = 0
public const PhoneType36__HOME136: PhoneType36 = 1
public const PhoneType36__WORK236: PhoneType36 = 2

public type Kind36 = Int32
public const Kind36__KA36: Kind36 = 0

public type PhoneType37 = Int32
public const PhoneType37__MOBILE370: PhoneType37 = 0
public const PhoneType37__HOME137: PhoneType37 = 1
public const PhoneType37__WORK237: PhoneType37 = 2

public type Kind37 = Int32
public const Kind37__KA37: Kind37 = 0

public type PhoneType38 = Int32
public const PhoneType38__MOBILE380: PhoneType38 = 0
public const PhoneType38__HOME138: PhoneType38 = 1
public const PhoneType38__WORK238: PhoneType38 = 2

public type Kind38 = Int32
public const Kind38__KA38: Kind38 = 0

public type PhoneType39 = Int32
public const PhoneType39__MOBILE390: PhoneType39 = 0
public const PhoneType39__HOME139: PhoneType39 = 1
public const PhoneType39__WORK239: PhoneType39 = 2

public type Kind39 = Int32
public const Kind39__KA39: Kind39 = 0

public type PhoneType310 = Int32
public const PhoneType310__MOBILE3100: PhoneType310 = 0
public const PhoneType310__HOME1310: PhoneType310 = 1
public const PhoneType310__WORK2310: PhoneType310 = 2

public type Kind310 = Int32
public const Kind310__KA310: Kind310 = 0
