package p0.big

import std.collection.*
import protobuf.*

//@InteropV2[ArkTS]
public class Person21 <: MessageLite & TypedMessage<Person21> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person21 { let _x = Person21(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person21 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone21 <: MessageLite & TypedMessage<Phone21> {
    private var p_phoneType: Int32/*PhoneType21*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType21*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone21 { let _x = Phone21(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone21 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount21 <: MessageLite & TypedMessage<SocialAccount21> {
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
    public static func fromBytes(src: BytesReader):SocialAccount21 { let _x = SocialAccount21(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount21 { fromBytes(SimpleReader(src)) }
}

public type Example21_Kind21 = Int32
//@InteropV2[ArkTS] //enum value
public const Example21_Kind21__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example21 <: MessageLite & TypedMessage<Example21> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example21 { let m = Example21(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example21 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A21 <: MessageLite & TypedMessage<A21> {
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
    public static func fromBytes(src: BytesReader):A21 { let _x = A21(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A21 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person22 <: MessageLite & TypedMessage<Person22> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person22 { let _x = Person22(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person22 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone22 <: MessageLite & TypedMessage<Phone22> {
    private var p_phoneType: Int32/*PhoneType22*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType22*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone22 { let _x = Phone22(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone22 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount22 <: MessageLite & TypedMessage<SocialAccount22> {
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
    public static func fromBytes(src: BytesReader):SocialAccount22 { let _x = SocialAccount22(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount22 { fromBytes(SimpleReader(src)) }
}

public type Example22_Kind22 = Int32
//@InteropV2[ArkTS] //enum value
public const Example22_Kind22__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example22 <: MessageLite & TypedMessage<Example22> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example22 { let m = Example22(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example22 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A22 <: MessageLite & TypedMessage<A22> {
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
    public static func fromBytes(src: BytesReader):A22 { let _x = A22(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A22 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person23 <: MessageLite & TypedMessage<Person23> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person23 { let _x = Person23(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person23 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone23 <: MessageLite & TypedMessage<Phone23> {
    private var p_phoneType: Int32/*PhoneType23*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType23*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone23 { let _x = Phone23(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone23 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount23 <: MessageLite & TypedMessage<SocialAccount23> {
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
    public static func fromBytes(src: BytesReader):SocialAccount23 { let _x = SocialAccount23(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount23 { fromBytes(SimpleReader(src)) }
}

public type Example23_Kind23 = Int32
//@InteropV2[ArkTS] //enum value
public const Example23_Kind23__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example23 <: MessageLite & TypedMessage<Example23> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example23 { let m = Example23(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example23 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A23 <: MessageLite & TypedMessage<A23> {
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
    public static func fromBytes(src: BytesReader):A23 { let _x = A23(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A23 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person24 <: MessageLite & TypedMessage<Person24> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person24 { let _x = Person24(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person24 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone24 <: MessageLite & TypedMessage<Phone24> {
    private var p_phoneType: Int32/*PhoneType24*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType24*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone24 { let _x = Phone24(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone24 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount24 <: MessageLite & TypedMessage<SocialAccount24> {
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
    public static func fromBytes(src: BytesReader):SocialAccount24 { let _x = SocialAccount24(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount24 { fromBytes(SimpleReader(src)) }
}

public type Example24_Kind24 = Int32
//@InteropV2[ArkTS] //enum value
public const Example24_Kind24__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example24 <: MessageLite & TypedMessage<Example24> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example24 { let m = Example24(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example24 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A24 <: MessageLite & TypedMessage<A24> {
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
    public static func fromBytes(src: BytesReader):A24 { let _x = A24(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A24 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person25 <: MessageLite & TypedMessage<Person25> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person25 { let _x = Person25(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person25 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone25 <: MessageLite & TypedMessage<Phone25> {
    private var p_phoneType: Int32/*PhoneType25*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType25*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone25 { let _x = Phone25(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone25 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount25 <: MessageLite & TypedMessage<SocialAccount25> {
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
    public static func fromBytes(src: BytesReader):SocialAccount25 { let _x = SocialAccount25(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount25 { fromBytes(SimpleReader(src)) }
}

public type Example25_Kind25 = Int32
//@InteropV2[ArkTS] //enum value
public const Example25_Kind25__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example25 <: MessageLite & TypedMessage<Example25> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example25 { let m = Example25(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example25 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A25 <: MessageLite & TypedMessage<A25> {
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
    public static func fromBytes(src: BytesReader):A25 { let _x = A25(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A25 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person26 <: MessageLite & TypedMessage<Person26> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person26 { let _x = Person26(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person26 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone26 <: MessageLite & TypedMessage<Phone26> {
    private var p_phoneType: Int32/*PhoneType26*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType26*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone26 { let _x = Phone26(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone26 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount26 <: MessageLite & TypedMessage<SocialAccount26> {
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
    public static func fromBytes(src: BytesReader):SocialAccount26 { let _x = SocialAccount26(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount26 { fromBytes(SimpleReader(src)) }
}

public type Example26_Kind26 = Int32
//@InteropV2[ArkTS] //enum value
public const Example26_Kind26__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example26 <: MessageLite & TypedMessage<Example26> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example26 { let m = Example26(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example26 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A26 <: MessageLite & TypedMessage<A26> {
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
    public static func fromBytes(src: BytesReader):A26 { let _x = A26(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A26 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person27 <: MessageLite & TypedMessage<Person27> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person27 { let _x = Person27(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person27 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone27 <: MessageLite & TypedMessage<Phone27> {
    private var p_phoneType: Int32/*PhoneType27*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType27*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone27 { let _x = Phone27(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone27 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount27 <: MessageLite & TypedMessage<SocialAccount27> {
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
    public static func fromBytes(src: BytesReader):SocialAccount27 { let _x = SocialAccount27(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount27 { fromBytes(SimpleReader(src)) }
}

public type Example27_Kind27 = Int32
//@InteropV2[ArkTS] //enum value
public const Example27_Kind27__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example27 <: MessageLite & TypedMessage<Example27> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example27 { let m = Example27(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example27 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A27 <: MessageLite & TypedMessage<A27> {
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
    public static func fromBytes(src: BytesReader):A27 { let _x = A27(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A27 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person28 <: MessageLite & TypedMessage<Person28> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person28 { let _x = Person28(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person28 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone28 <: MessageLite & TypedMessage<Phone28> {
    private var p_phoneType: Int32/*PhoneType28*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType28*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone28 { let _x = Phone28(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone28 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount28 <: MessageLite & TypedMessage<SocialAccount28> {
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
    public static func fromBytes(src: BytesReader):SocialAccount28 { let _x = SocialAccount28(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount28 { fromBytes(SimpleReader(src)) }
}

public type Example28_Kind28 = Int32
//@InteropV2[ArkTS] //enum value
public const Example28_Kind28__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example28 <: MessageLite & TypedMessage<Example28> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example28 { let m = Example28(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example28 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A28 <: MessageLite & TypedMessage<A28> {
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
    public static func fromBytes(src: BytesReader):A28 { let _x = A28(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A28 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person29 <: MessageLite & TypedMessage<Person29> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person29 { let _x = Person29(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person29 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone29 <: MessageLite & TypedMessage<Phone29> {
    private var p_phoneType: Int32/*PhoneType29*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType29*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone29 { let _x = Phone29(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone29 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount29 <: MessageLite & TypedMessage<SocialAccount29> {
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
    public static func fromBytes(src: BytesReader):SocialAccount29 { let _x = SocialAccount29(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount29 { fromBytes(SimpleReader(src)) }
}

public type Example29_Kind29 = Int32
//@InteropV2[ArkTS] //enum value
public const Example29_Kind29__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example29 <: MessageLite & TypedMessage<Example29> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example29 { let m = Example29(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example29 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A29 <: MessageLite & TypedMessage<A29> {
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
    public static func fromBytes(src: BytesReader):A29 { let _x = A29(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A29 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Person210 <: MessageLite & TypedMessage<Person210> {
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
        associates!: Array<(String, String)> = []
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
    public static func fromBytes(src: BytesReader):Person210 { let _x = Person210(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Person210 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class Phone210 <: MessageLite & TypedMessage<Phone210> {
    private var p_phoneType: Int32/*PhoneType210*/
    private var p_phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType210*/ = -1,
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
    public static func fromBytes(src: BytesReader):Phone210 { let _x = Phone210(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):Phone210 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class SocialAccount210 <: MessageLite & TypedMessage<SocialAccount210> {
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
    public static func fromBytes(src: BytesReader):SocialAccount210 { let _x = SocialAccount210(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):SocialAccount210 { fromBytes(SimpleReader(src)) }
}

public type Example210_Kind210 = Int32
//@InteropV2[ArkTS] //enum value
public const Example210_Kind210__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example210 <: MessageLite & TypedMessage<Example210> {
    public init() { m_innerInit() }
    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 { 0 }
    //@InteropV2[ArkTS,Invisible]
    public func unpack(src: BytesReader): Unit { while (!src.isEmpty()) { m_unknown(src, src.parseTag()) }; markDirty() }
    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit { m_unknown(out) }
    public func pack(): Array<Byte> { super.pack() }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example210 { let m = Example210(); m.unpack(src); m }
    public static func fromBytes(src: Array<Byte>):Example210 { fromBytes(SimpleReader(src)) }
}

//@InteropV2[ArkTS]
public class A210 <: MessageLite & TypedMessage<A210> {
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
    public static func fromBytes(src: BytesReader):A210 { let _x = A210(); _x.unpack(src); _x }
    public static func fromBytes(src: Array<Byte>):A210 { fromBytes(SimpleReader(src)) }
}

public type PhoneType21 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType21__MOBILE210: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType21__HOME121: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType21__WORK221: Int32 = 2

public type Kind21 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind21__KA21: Int32 = 0

public type PhoneType22 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType22__MOBILE220: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType22__HOME122: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType22__WORK222: Int32 = 2

public type Kind22 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind22__KA22: Int32 = 0

public type PhoneType23 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType23__MOBILE230: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType23__HOME123: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType23__WORK223: Int32 = 2

public type Kind23 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind23__KA23: Int32 = 0

public type PhoneType24 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType24__MOBILE240: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType24__HOME124: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType24__WORK224: Int32 = 2

public type Kind24 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind24__KA24: Int32 = 0

public type PhoneType25 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType25__MOBILE250: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType25__HOME125: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType25__WORK225: Int32 = 2

public type Kind25 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind25__KA25: Int32 = 0

public type PhoneType26 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType26__MOBILE260: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType26__HOME126: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType26__WORK226: Int32 = 2

public type Kind26 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind26__KA26: Int32 = 0

public type PhoneType27 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType27__MOBILE270: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType27__HOME127: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType27__WORK227: Int32 = 2

public type Kind27 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind27__KA27: Int32 = 0

public type PhoneType28 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType28__MOBILE280: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType28__HOME128: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType28__WORK228: Int32 = 2

public type Kind28 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind28__KA28: Int32 = 0

public type PhoneType29 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType29__MOBILE290: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType29__HOME129: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType29__WORK229: Int32 = 2

public type Kind29 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind29__KA29: Int32 = 0

public type PhoneType210 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType210__MOBILE2100: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType210__HOME1210: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType210__WORK2210: Int32 = 2

public type Kind210 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind210__KA210: Int32 = 0
