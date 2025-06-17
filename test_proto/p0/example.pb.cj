package p0

import std.collection.*
import protobuf.*
import protobuf.gen.*
public let file_example: DescFile = fileDesc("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", [])

public let PersonSchema: DescMessage = messageDesc<Person>(file_example, 0, [])

public class Person <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedWrapper<Phone>
    public let socialAccounts: RepeatedWrapper<SocialAccount>
    public let associates: MapWrapper<String, String>

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedWrapper<Phone> = RepeatedWrapper(),
        socialAccounts!: RepeatedWrapper<SocialAccount> = RepeatedWrapper(),
        associates!: MapWrapper<String, String> = MapWrapper()
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.socialAccounts = socialAccounts
        this.associates = associates
    }

    public func setName(v:String): Unit { this.name = v }


    public func setEmail(v:String): Unit { this.email = v }
}

public let PhoneSchema: DescMessage = messageDesc<Phone>(file_example, 1, [])

public class Phone <: Message {
    public var phoneType: PhoneType0
    public var phoneNumber: String

    public init(
        phoneType!: PhoneType0 = PhoneType0.empty(),
        phoneNumber!: String = ""
    ) {
        this.phoneType = phoneType
        this.phoneNumber = phoneNumber
    }


    public func setPhonenumber(v:String): Unit { this.phoneNumber = v }
}

public let SocialAccountSchema: DescMessage = messageDesc<SocialAccount>(file_example, 2, [])

public class SocialAccount <: Message {
    public var account: SocialAccount_Oneof_Account

    public init(
        account!: SocialAccount_Oneof_Account = SocialAccount_Oneof_Account.None
    ) {
        this.account = account
    }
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

public class Example {
}

public let ASchema: DescMessage = messageDesc<A>(file_example, 4, [])

public class A <: Message {
    public let kind: RepeatedWrapper<Kind>

    public init(
        kind!: RepeatedWrapper<Kind> = RepeatedWrapper()
    ) {
        this.kind = kind
    }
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
