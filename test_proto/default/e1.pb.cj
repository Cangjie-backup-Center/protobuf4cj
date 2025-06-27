package default

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_e1_proto: DescFile = fileDesc("CghlMS5wcm90bxIHZGVmYXVsdCJDCgdQZXJzb24xEhIKBG5hbWUYASABKAlSBG5hbWUSDgoCaWQYAiABKAVSAmlkEhQKBWVtYWlsGAMgASgJUgVlbWFpbErPAQoGEgQAAAYBCggKAQwSAwAAEgoKCgIEABIEAgAGAQoKCgMEAAESAwIIDwoLCgQEAAIAEgMDBBQKDAoFBAACAAUSAwMECgoMCgUEAAIAARIDAwsPCgwKBQQAAgADEgMDEhMKCwoEBAACARIDBAQRCgwKBQQAAgEFEgMEBAkKDAoFBAACAQESAwQKDAoMCgUEAAIBAxIDBA8QCgsKBAQAAgISAwUEFQoMCgUEAAICBRIDBQQKCgwKBQQAAgIBEgMFCxAKDAoFBAACAgMSAwUTFGIGcHJvdG8z", [])

public let Person1Schema: DescMessage = messageDesc<Person1>(file_e1_proto, 0, [])

//@InteropV2[ArkTS]
public class Person1 <: Message {
    public var name: String
    public var id: Int32
    public var email: String

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = ""
    ) {
        this.name = name
        this.id = id
        this.email = email
    }

    public func set__name(v:String): Unit { this.name = v }

    public func set__email(v:String): Unit { this.email = v }
    public func pack(): Array<Byte>{
        toBinary<Person1>(Person1Schema, this)
    }

    public static func empty(): Person1 { Person1() }
}
//@InteropV2[ArkTS]
public func Person1Unpack(bytes: Array<Byte>): Person1 {
    fromBinary<Person1>(Person1Schema, bytes /*tomsg*/)
}
