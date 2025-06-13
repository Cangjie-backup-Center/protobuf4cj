package default

import std.collection.*
import protobuf.*
import protobuf.gen.*
public let file_e1: DescFile = fileDesc("CghlMS5wcm90bxIHZGVmYXVsdCJDCgdQZXJzb24xEhIKBG5hbWUYASABKAlSBG5hbWUSDgoCaWQYAiABKAVSAmlkEhQKBWVtYWlsGAMgASgJUgVlbWFpbErPAQoGEgQAAAYBCggKAQwSAwAAEgoKCgIEABIEAgAGAQoKCgMEAAESAwIIDwoLCgQEAAIAEgMDBBQKDAoFBAACAAUSAwMECgoMCgUEAAIAARIDAwsPCgwKBQQAAgADEgMDEhMKCwoEBAACARIDBAQRCgwKBQQAAgEFEgMEBAkKDAoFBAACAQESAwQKDAoMCgUEAAIBAxIDBA8QCgsKBAQAAgISAwUEFQoMCgUEAAICBRIDBQQKCgwKBQQAAgIBEgMFCxAKDAoFBAACAgMSAwUTFGIGcHJvdG8z", [])

public let Person1Schema: DescMessage = messageDesc<Person1>(file_e1, 0, [])

public class Person1 <: Message {
    private var p_name: ?String
    private var p_id: ?Int32
    private var p_email: ?String

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = ""
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
    }

    public mut prop name: String { get() { p_name.getOrThrow() } set(_v) { p_name = _v; } }

    public mut prop id: Int32 { get() { p_id.getOrThrow() } set(_v) { p_id = _v; } }

    public mut prop email: String { get() { p_email.getOrThrow() } set(_v) { p_email = _v; } }
}
