package p0.p1

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_person_proto: DescFile = fileDesc("CgxwZXJzb24ucHJvdG8SBXAwLnAxIrICCgZQZXJzb24SEgoEbmFtZRgBIAEoCVIEbmFtZRIOCgJpZBgCIAEoBVICaWQSFAoFZW1haWwYAyABKAlSBWVtYWlsEhYKBnBob25lcxgEIAMoCVIGcGhvbmVzEjoKCXJlbGF0aW9ucxgFIAMoCzIcLnAwLnAxLlBlcnNvbi5SZWxhdGlvbnNFbnRyeVIJcmVsYXRpb25zEh8KBGtpbmQYBiABKA4yCy5wMC5wMS5LaW5kUgRraW5kEhAKAm8xGAcgASgJSABSAm8xEhAKAm8yGAggASgDSABSAm8yGksKDlJlbGF0aW9uc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EiMKBXZhbHVlGAIgASgLMg0ucDAucDEuUGVyc29uUgV2YWx1ZToCOAFCCAoGb3RoZXJzKhQKBEtpbmQSBQoBQRAAEgUKAUIQAUqABQoGEgQAABQBCggKAQwSAwAAEgoICgECEgMCAA4KCgoCBAASBAQADwEKCgoDBAABEgMECA4KCwoEBAACABIDBQQUCgwKBQQAAgAFEgMFBAoKDAoFBAACAAESAwULDwoMCgUEAAIAAxIDBRITCgsKBAQAAgESAwYEEQoMCgUEAAIBBRIDBgQJCgwKBQQAAgEBEgMGCgwKDAoFBAACAQMSAwYPEAoLCgQEAAICEgMHBBUKDAoFBAACAgUSAwcECgoMCgUEAAICARIDBwsQCgwKBQQAAgIDEgMHExQKCwoEBAACAxIDCAQfCgwKBQQAAgMEEgMIBAwKDAoFBAACAwUSAwgNEwoMCgUEAAIDARIDCBQaCgwKBQQAAgMDEgMIHR4KCwoEBAACBBIDCQQmCgwKBQQAAgQGEgMJBBcKDAoFBAACBAESAwkYIQoMCgUEAAIEAxIDCSQlCgsKBAQAAgUSAwoEEgoMCgUEAAIFBhIDCgQICgwKBQQAAgUBEgMKCQ0KDAoFBAACBQMSAwoQEQoMCgQEAAgAEgQLBA4FCgwKBQQACAABEgMLChAKCwoEBAACBhIDDAgWCgwKBQQAAgYFEgMMCA4KDAoFBAACBgESAwwPEQoMCgUEAAIGAxIDDBQVCgsKBAQAAgcSAw0IFQoMCgUEAAIHBRIDDQgNCgwKBQQAAgcBEgMNDhAKDAoFBAACBwMSAw0TFAoKCgIFABIEEQAUAQoKCgMFAAESAxEFCQoLCgQFAAIAEgMSBAoKDAoFBQACAAESAxIEBQoMCgUFAAIAAhIDEggJCgsKBAUAAgESAxMECgoMCgUFAAIBARIDEwQFCgwKBQUAAgECEgMTCAliBnByb3RvMw", [])

public let PersonSchema: DescMessage = messageDesc<Person>(file_person_proto, 0, [])

//@InteropV2[ArkTS]
public class Person <: Message {
    public var name: String
    public var id: Int32
    public var email: String
    public let phones: RepeatedField<String>
    public let relations: MapField<String, Person>
    public var kind: Int32/*Kind*/
    private var others_: Any = ()
    private var othersCase_: Int32 = 0

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = "",
        phones!: RepeatedField<String> = RepeatedField(),
        relations!: MapField<String, Person> = MapField(),
        kind!: Int32/*Kind*/ = -1
    ) {
        this.name = name
        this.id = id
        this.email = email
        this.phones = phones
        this.relations = relations
        this.kind = kind
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }

    public func hasO1(): Bool { othersCase_ == 7 }
    public func getO1(): String {
        if (othersCase_ == 7 && others_ is String) {
            (others_ as String).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setO1(v: String): Unit { othersCase_ = 7; others_ = v }

    public func hasO2(): Bool { othersCase_ == 8 }
    public func getO2(): Int64 {
        if (othersCase_ == 8 && others_ is Int64) {
            (others_ as Int64).getOrThrow()
        } else {
            throw UnexpectedOneofException()
        }
    }
    public func setO2(v: Int64): Unit { othersCase_ = 8; others_ = v }

    public func isSetOthers(): Bool{ othersCase_!=0 }
    public func clearOthers(): Unit{ othersCase_=0; others_=() }
    public func pack(): Array<Byte>{
        toBinary<Person>(PersonSchema, this)
    }

    public static func empty(): Person { Person() }
}
//@InteropV2[ArkTS]
public func PersonUnpack(bytes: Array<Byte>): Person {
    fromBinary<Person>(PersonSchema, bytes /*tomsg*/)
}

public type Kind = Int32
//@InteropV2[ArkTS] //enum value
public const Kind__A: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const Kind__B: Int32 = 1
