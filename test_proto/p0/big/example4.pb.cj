package p0.big

import std.collection.*
import protobuf.*

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person41 { let _x = Person41(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person41 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone41 <: MessageLite & TypedMessage<Phone41> {
    private var p_phoneType: Int32/*PhoneType41*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType41*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType41*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone41 { let _x = Phone41(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone41 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount41 <: MessageLite & TypedMessage<SocialAccount41> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount41 { let _x = SocialAccount41(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount41 { fromBytes(SimpleReader(src)) }
}

public type Example41_Kind41 = Int32
//@InteropV2[ArkTS] //enum value
public const Example41_Kind41__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example41 <: MessageLite & TypedMessage<Example41> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example41 { let m = Example41(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example41 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A41 <: MessageLite & TypedMessage<A41> {
    public let kind: RepeatedField<Int32/*Kind41*/>

    public init(
        kind!: Array<Int32/*Kind41*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind41*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A41 { let _x = A41(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A41 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person42 { let _x = Person42(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person42 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone42 <: MessageLite & TypedMessage<Phone42> {
    private var p_phoneType: Int32/*PhoneType42*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType42*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType42*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone42 { let _x = Phone42(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone42 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount42 <: MessageLite & TypedMessage<SocialAccount42> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount42 { let _x = SocialAccount42(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount42 { fromBytes(SimpleReader(src)) }
}

public type Example42_Kind42 = Int32
//@InteropV2[ArkTS] //enum value
public const Example42_Kind42__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example42 <: MessageLite & TypedMessage<Example42> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example42 { let m = Example42(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example42 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A42 <: MessageLite & TypedMessage<A42> {
    public let kind: RepeatedField<Int32/*Kind42*/>

    public init(
        kind!: Array<Int32/*Kind42*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind42*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A42 { let _x = A42(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A42 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person43 { let _x = Person43(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person43 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone43 <: MessageLite & TypedMessage<Phone43> {
    private var p_phoneType: Int32/*PhoneType43*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType43*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType43*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone43 { let _x = Phone43(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone43 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount43 <: MessageLite & TypedMessage<SocialAccount43> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount43 { let _x = SocialAccount43(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount43 { fromBytes(SimpleReader(src)) }
}

public type Example43_Kind43 = Int32
//@InteropV2[ArkTS] //enum value
public const Example43_Kind43__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example43 <: MessageLite & TypedMessage<Example43> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example43 { let m = Example43(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example43 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A43 <: MessageLite & TypedMessage<A43> {
    public let kind: RepeatedField<Int32/*Kind43*/>

    public init(
        kind!: Array<Int32/*Kind43*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind43*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A43 { let _x = A43(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A43 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person44 { let _x = Person44(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person44 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone44 <: MessageLite & TypedMessage<Phone44> {
    private var p_phoneType: Int32/*PhoneType44*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType44*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType44*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone44 { let _x = Phone44(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone44 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount44 <: MessageLite & TypedMessage<SocialAccount44> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount44 { let _x = SocialAccount44(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount44 { fromBytes(SimpleReader(src)) }
}

public type Example44_Kind44 = Int32
//@InteropV2[ArkTS] //enum value
public const Example44_Kind44__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example44 <: MessageLite & TypedMessage<Example44> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example44 { let m = Example44(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example44 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A44 <: MessageLite & TypedMessage<A44> {
    public let kind: RepeatedField<Int32/*Kind44*/>

    public init(
        kind!: Array<Int32/*Kind44*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind44*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A44 { let _x = A44(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A44 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person45 { let _x = Person45(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person45 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone45 <: MessageLite & TypedMessage<Phone45> {
    private var p_phoneType: Int32/*PhoneType45*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType45*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType45*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone45 { let _x = Phone45(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone45 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount45 <: MessageLite & TypedMessage<SocialAccount45> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount45 { let _x = SocialAccount45(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount45 { fromBytes(SimpleReader(src)) }
}

public type Example45_Kind45 = Int32
//@InteropV2[ArkTS] //enum value
public const Example45_Kind45__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example45 <: MessageLite & TypedMessage<Example45> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example45 { let m = Example45(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example45 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A45 <: MessageLite & TypedMessage<A45> {
    public let kind: RepeatedField<Int32/*Kind45*/>

    public init(
        kind!: Array<Int32/*Kind45*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind45*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A45 { let _x = A45(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A45 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person46 { let _x = Person46(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person46 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone46 <: MessageLite & TypedMessage<Phone46> {
    private var p_phoneType: Int32/*PhoneType46*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType46*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType46*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone46 { let _x = Phone46(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone46 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount46 <: MessageLite & TypedMessage<SocialAccount46> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount46 { let _x = SocialAccount46(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount46 { fromBytes(SimpleReader(src)) }
}

public type Example46_Kind46 = Int32
//@InteropV2[ArkTS] //enum value
public const Example46_Kind46__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example46 <: MessageLite & TypedMessage<Example46> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example46 { let m = Example46(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example46 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A46 <: MessageLite & TypedMessage<A46> {
    public let kind: RepeatedField<Int32/*Kind46*/>

    public init(
        kind!: Array<Int32/*Kind46*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind46*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A46 { let _x = A46(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A46 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person47 { let _x = Person47(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person47 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone47 <: MessageLite & TypedMessage<Phone47> {
    private var p_phoneType: Int32/*PhoneType47*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType47*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType47*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone47 { let _x = Phone47(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone47 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount47 <: MessageLite & TypedMessage<SocialAccount47> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount47 { let _x = SocialAccount47(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount47 { fromBytes(SimpleReader(src)) }
}

public type Example47_Kind47 = Int32
//@InteropV2[ArkTS] //enum value
public const Example47_Kind47__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example47 <: MessageLite & TypedMessage<Example47> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example47 { let m = Example47(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example47 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A47 <: MessageLite & TypedMessage<A47> {
    public let kind: RepeatedField<Int32/*Kind47*/>

    public init(
        kind!: Array<Int32/*Kind47*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind47*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A47 { let _x = A47(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A47 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person48 { let _x = Person48(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person48 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone48 <: MessageLite & TypedMessage<Phone48> {
    private var p_phoneType: Int32/*PhoneType48*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType48*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType48*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone48 { let _x = Phone48(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone48 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount48 <: MessageLite & TypedMessage<SocialAccount48> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount48 { let _x = SocialAccount48(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount48 { fromBytes(SimpleReader(src)) }
}

public type Example48_Kind48 = Int32
//@InteropV2[ArkTS] //enum value
public const Example48_Kind48__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example48 <: MessageLite & TypedMessage<Example48> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example48 { let m = Example48(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example48 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A48 <: MessageLite & TypedMessage<A48> {
    public let kind: RepeatedField<Int32/*Kind48*/>

    public init(
        kind!: Array<Int32/*Kind48*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind48*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A48 { let _x = A48(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A48 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person49 { let _x = Person49(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person49 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone49 <: MessageLite & TypedMessage<Phone49> {
    private var p_phoneType: Int32/*PhoneType49*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType49*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType49*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone49 { let _x = Phone49(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone49 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount49 <: MessageLite & TypedMessage<SocialAccount49> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount49 { let _x = SocialAccount49(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount49 { fromBytes(SimpleReader(src)) }
}

public type Example49_Kind49 = Int32
//@InteropV2[ArkTS] //enum value
public const Example49_Kind49__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example49 <: MessageLite & TypedMessage<Example49> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example49 { let m = Example49(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example49 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A49 <: MessageLite & TypedMessage<A49> {
    public let kind: RepeatedField<Int32/*Kind49*/>

    public init(
        kind!: Array<Int32/*Kind49*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind49*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A49 { let _x = A49(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A49 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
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
    public static func fromBytes(src: BytesReader):Person410 { let _x = Person410(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person410 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone410 <: MessageLite & TypedMessage<Phone410> {
    private var p_phoneType: Int32/*PhoneType410*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType410*/ = -1,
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

    public mut prop phoneType: Int32/*PhoneType410*/ { get() { p_phoneType } set(_v) { p_phoneType = _v; markDirty() } }

    public mut prop phoneNumber: String { get() { p_phoneNumber } set(_v) { p_phoneNumber = _v; markDirty() } }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!p_phoneType==-1) { _x += 1 + sintSize(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { _x += 1 + binSize(p_phoneNumber) }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!p_phoneType==-1) { outappend(8); out.packVarint(p_phoneType) }
        if (!p_phoneNumber.isEmpty()) { outappend(18); out.packBin(p_phoneNumber) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Phone410 { let _x = Phone410(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone410 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount410 <: MessageLite & TypedMessage<SocialAccount410> {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
        m_init()
    }

    //@InteropV2[ArkTS,Invisible]
    private func m_init():Unit {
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

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        match (accountCase_) {
            case 1 => let _v= getQq();_x += 1 + binSize(_v)
            case 2 => let _v= getWechat();_x += 1 + binSize(_v)
            case _ => ()
        }
        return _x
    }

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        match (0) {
            case _ where hasQq() => outappend(10); out.packBin(getQq())
            case _ where hasWechat() => outappend(18); out.packBin(getWechat())
            case _ => ()
        }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):SocialAccount410 { let _x = SocialAccount410(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount410 { fromBytes(SimpleReader(src)) }
}

public type Example410_Kind410 = Int32
//@InteropV2[ArkTS] //enum value
public const Example410_Kind410__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example410 <: MessageLite & TypedMessage<Example410> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example410 { let m = Example410(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example410 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A410 <: MessageLite & TypedMessage<A410> {
    public let kind: RepeatedField<Int32/*Kind410*/>

    public init(
        kind!: Array<Int32/*Kind410*/> = []
    ) {
        this.kind = RepeatedField<Int32/*Kind410*/>(kind)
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

    public func unpack(src: Array<Byte>): Unit {unpack(SimpleReader(src))}
    //@InteropV2[ArkTS,Invisible]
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

    public func pack(): Array<Byte> {super.pack()}
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!kind.isEmpty()) { outappend(10); var _s = 0; for (_i in kind) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in kind) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):A410 { let _x = A410(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A410 { fromBytes(SimpleReader(src)) }
}

public type PhoneType41 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType41__MOBILE410: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType41__HOME141: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType41__WORK241: Int32 = 2

public type Kind41 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind41__KA41: Int32 = 0

public type PhoneType42 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType42__MOBILE420: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType42__HOME142: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType42__WORK242: Int32 = 2

public type Kind42 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind42__KA42: Int32 = 0

public type PhoneType43 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType43__MOBILE430: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType43__HOME143: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType43__WORK243: Int32 = 2

public type Kind43 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind43__KA43: Int32 = 0

public type PhoneType44 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType44__MOBILE440: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType44__HOME144: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType44__WORK244: Int32 = 2

public type Kind44 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind44__KA44: Int32 = 0

public type PhoneType45 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType45__MOBILE450: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType45__HOME145: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType45__WORK245: Int32 = 2

public type Kind45 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind45__KA45: Int32 = 0

public type PhoneType46 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType46__MOBILE460: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType46__HOME146: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType46__WORK246: Int32 = 2

public type Kind46 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind46__KA46: Int32 = 0

public type PhoneType47 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType47__MOBILE470: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType47__HOME147: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType47__WORK247: Int32 = 2

public type Kind47 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind47__KA47: Int32 = 0

public type PhoneType48 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType48__MOBILE480: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType48__HOME148: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType48__WORK248: Int32 = 2

public type Kind48 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind48__KA48: Int32 = 0

public type PhoneType49 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType49__MOBILE490: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType49__HOME149: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType49__WORK249: Int32 = 2

public type Kind49 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind49__KA49: Int32 = 0

public type PhoneType410 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType410__MOBILE4100: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType410__HOME1410: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType410__WORK2410: Int32 = 2

public type Kind410 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind410__KA410: Int32 = 0
