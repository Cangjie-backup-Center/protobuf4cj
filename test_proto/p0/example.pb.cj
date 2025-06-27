package p0

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_example_proto: DescFile = fileDesc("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", [])

public let PersonSchema: DescMessage = messageDesc<Person>(file_example_proto, 0, [])

//@InteropV2[ArkTS]
public class Person <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<Phone>
    public let socialAccounts: RepeatedField<SocialAccount>
    public let associates: MapField<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<Phone> = RepeatedField(),
        socialAccounts!: RepeatedField<SocialAccount> = RepeatedField(),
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
        toBinary<Person>(PersonSchema, this)
    }

    public static func empty(): Person { Person() }
}
//@InteropV2[ArkTS]
public func PersonUnpack(bytes: Array<Byte>): Person {
    fromBinary<Person>(PersonSchema, bytes /*tomsg*/)
}

public let PhoneSchema: DescMessage = messageDesc<Phone>(file_example_proto, 1, [])

//@InteropV2[ArkTS]
public class Phone <: Message {
    public var phoneType: Int32/*PhoneType0*/
    public var phoneNumber: String

    public init(
        phoneType!: Int32/*PhoneType0*/ = -1,
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }

    public func set__phoneNumber(v:String): Unit { this.phoneNumber = v }
    public func pack(): Array<Byte>{
        toBinary<Phone>(PhoneSchema, this)
    }

    public static func empty(): Phone { Phone() }
}
//@InteropV2[ArkTS]
public func PhoneUnpack(bytes: Array<Byte>): Phone {
    fromBinary<Phone>(PhoneSchema, bytes /*tomsg*/)
}

public let SocialAccountSchema: DescMessage = messageDesc<SocialAccount>(file_example_proto, 2, [])

//@InteropV2[ArkTS]
public class SocialAccount <: Message {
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
        toBinary<SocialAccount>(SocialAccountSchema, this)
    }

    public static func empty(): SocialAccount { SocialAccount() }
}
//@InteropV2[ArkTS]
public func SocialAccountUnpack(bytes: Array<Byte>): SocialAccount {
    fromBinary<SocialAccount>(SocialAccountSchema, bytes /*tomsg*/)
}

public type Example_Kind = Int32
//@InteropV2[ArkTS] //enum value
public const Example_Kind__A: Int32 = 0

//@InteropV2[ArkTS]
public class Example <: Message {
    public init(){}
}

public let ASchema: DescMessage = messageDesc<A>(file_example_proto, 4, [])

//@InteropV2[ArkTS]
public class A <: Message {
    public let kind: RepeatedField<Int32/*Kind*/>

    public init(
        kind!: RepeatedField<Int32/*Kind*/> = RepeatedField()
    ) {
        this.kind = kind
    }
    public func pack(): Array<Byte>{
        toBinary<A>(ASchema, this)
    }

    public static func empty(): A { A() }
}
//@InteropV2[ArkTS]
public func AUnpack(bytes: Array<Byte>): A {
    fromBinary<A>(ASchema, bytes /*tomsg*/)
}

public type PhoneType0 = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType0__MOBILE0: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType0__HOME1: Int32 = 1
//@InteropV2[ArkTS] //enum value
public const PhoneType0__WORK2: Int32 = 2

public type Kind = Int32
//@InteropV2[ArkTS] //enum value
public const Kind__KA: Int32 = 0
