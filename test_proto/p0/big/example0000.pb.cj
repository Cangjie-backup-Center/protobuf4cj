package p0.big

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_bigprotos_example0000_proto: DescFile = fileDesc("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", [])

public let Person0000Schema: DescMessage = messageDesc<Person0000>(file_bigprotos_example0000_proto, 0, [])

//@InteropV2[ArkTS]
public class Person0000 <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone0000>
    public let socialAccounts: RepeatedField<SocialAccount0000>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone0000> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount0000> = RepeatedField(),
        associates!: MapField<String, String> = MapField()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person0000>(Person0000Schema, this)
    }

    public static func empty(): Person0000 { Person0000() }
}
//@InteropV2[ArkTS]
public func Person0000Unpack(bytes: Array<Byte>): Person0000 {
    fromBinary<Person0000>(Person0000Schema, bytes /*tomsg*/)
}

public let Phone0000Schema: DescMessage = messageDesc<Phone0000>(file_bigprotos_example0000_proto, 1, [])

//@InteropV2[ArkTS]
public class Phone0000 <: Message {
    public var phoneType: Int32/*PhoneType0000*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType0000*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone0000>(Phone0000Schema, this)
    }

    public static func empty(): Phone0000 { Phone0000() }
}
//@InteropV2[ArkTS]
public func Phone0000Unpack(bytes: Array<Byte>): Phone0000 {
    fromBinary<Phone0000>(Phone0000Schema, bytes /*tomsg*/)
}

public let SocialAccount0000Schema: DescMessage = messageDesc<SocialAccount0000>(file_bigprotos_example0000_proto, 2, [])

//@InteropV2[ArkTS]
public class SocialAccount0000 <: Message {
    private var account_: Any = ()
    private var accountCase_: Int32 = 0

    public init() {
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
    public func pack(): Array<Byte>{
        toBinary<SocialAccount0000>(SocialAccount0000Schema, this)
    }

    public static func empty(): SocialAccount0000 { SocialAccount0000() }
}
//@InteropV2[ArkTS]
public func SocialAccount0000Unpack(bytes: Array<Byte>): SocialAccount0000 {
    fromBinary<SocialAccount0000>(SocialAccount0000Schema, bytes /*tomsg*/)
}

public type Example0000_Kind0000 = Int32
//@InteropV2[ArkTS] //enum value
public const Example0000_Kind0000__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example0000 <: Message {
    public init(){}
}

public let A0000Schema: DescMessage = messageDesc<A0000>(file_bigprotos_example0000_proto, 4, [])

//@InteropV2[ArkTS]
public class A0000 <: Message {
    public let kind: RepeatedField<Int32/*Kind0000*/>

    public init(
        kind!: RepeatedField<Int32/*Kind0000*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A0000>(A0000Schema, this)
    }

    public static func empty(): A0000 { A0000() }
}
//@InteropV2[ArkTS]
public func A0000Unpack(bytes: Array<Byte>): A0000 {
    fromBinary<A0000>(A0000Schema, bytes /*tomsg*/)
}

public type PhoneType0000 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType0000__MOBILE00000: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType0000__HOME10000: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType0000__WORK20000: Int32 = 2

public type Kind0000 = Int32
//@InteropV2[ArkTS] //enum value
public const Kind0000__KA0000: Int32 = 0
