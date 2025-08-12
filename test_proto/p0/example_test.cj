package p0

import protobuf.*
import std.reflect.*
import std.io.*
import stdx.encoding.json.stream.*
import stdx.encoding.json.*
import p0.p1 as pkg_p0_p1
import p0.p1.*

@Test
public func t1(): Unit {
    var p = Person(name: "asd")
    p.unpack(SimpleReader([]))
    var bytes = p.pack()
    println(bytes)

    p = Person(name: "asdaaa")
    bytes = p.pack()
    println(bytes)
    @Assert(bytes.size,8)

    p = Person()
    p.unpack(SimpleReader([10, 5, 97, 115, 100, 97, 97]))
    bytes = p.pack()
    println(bytes)
    @Assert(bytes.size,7)

    p = Person()
    p.unpack(SimpleReader([]))
    bytes = p.pack()
    println(bytes)
    @Assert(bytes.size,0)
}

@Test
public func json1(): Unit {
    let e2 = Example2(field1: 'field1', field2: 2, field3: 64, field4: MapField<UInt64, Int32>([(64, 1), (1, 0)]))
    let bytes = e2.pack()

    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    e2.toJson(writer)
    writer.flush()

    println("length:${buf.length} position:${buf.position} remainLength:${buf.remainLength} capacity:${buf.capacity}")
    let json = readString(buf)
    println(json)

    let reader = JsonReader(ByteBuffer(json.toArray()))
    let e21 = Example2.fromJson(reader)
    let bytes1 = e21.pack()

    @Assert(bytes,bytes1)
}

@Test
public func json2(): Unit {
    let e2 = Person(
        name: 'name',
        id: -32,
        email: 'email',
        phones: [Phone(phoneType: 1, phoneNumber: "9527"), Phone(phoneType: 2, phoneNumber: "aa9527")],
        socialAccounts: [
            SocialAccount(account: QQ("挨打的")),
            SocialAccount(account: WECHAT("这种下次下次")),
            SocialAccount()
        ],
        associates: MapField([('123', '自行车'), ('阿萨德', 'dfgh')])
    )
    let bytes = e2.pack()

    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    e2.toJson(writer)
    writer.flush()

    println("length:${buf.length} position:${buf.position} remainLength:${buf.remainLength} capacity:${buf.capacity}")
    let json = readString(buf)
    println(json)

    let reader = JsonReader(ByteBuffer(json.toArray()))
    let e21 = Person.fromJson(reader)
    let bytes1 = e21.pack()

    @Assert(bytes,bytes1)
}

@Test
public func json3(): Unit {
    let json = '{"k":"v"}'
    let r = JsonReader(ByteBuffer(json.toArray()))
    r.startObject()
    println(r.readName())
    r.readValue<String>()
    r.endObject()
}

@Test
public func json4(): Unit {
    let e2 = Person(
        name: 'name',
        id: -32,
        email: 'email',
        phones: [Phone(phoneType: 1, phoneNumber: "9527"), Phone(phoneType: 2, phoneNumber: "aa9527")],
        socialAccounts: [
            SocialAccount(account: QQ("挨打的")),
            SocialAccount(account: WECHAT("这种下次下次")),
            SocialAccount()
        ],
        associates: MapField([('123', '自行车'), ('阿萨德', 'dfgh')])
    )
    let bytes = e2.pack()

    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    e2.toJson(writer)
    writer.flush()
    let json = readString(buf)

    let pdebug = Person.fromBytes(SimpleReader(bytes))
    println(pdebug.phones[0].phoneType)
    println(pdebug.phones[0].phoneNumber)
    println(pdebug.phones[1].phoneType)
    println(pdebug.phones[1].phoneNumber)

    @Assert(json,Bytes2Message2Json<Person>(bytes))
    @Assert(bytes,Json2Message2Bytes<Person>(json))
}

@Test
public func pack5(): Unit {
    let p1 = Phone(phoneType: 1, phoneNumber: "00")
    let p2 = Phone(phoneType: 2, phoneNumber: "00")
    let b1 = p1.pack()
    let b2 = p2.pack()
    println(b1)
    println(b2)
    @Assert(b1!=b2)
}

@Test
public func json6(): Unit {
    let e3 = Example3()
    let bytes = e3.pack()

    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    e3.toJson(writer)
    writer.flush()
    let json = readString(buf)

    @Assert(json,Bytes2Message2Json<Example3>(bytes))
    @Assert(bytes,Json2Message2Bytes<Example3>(json))
}

@Test
public func json7(): Unit {
    let field4 = MapField<UInt64, Example3_e31>()
    field4.add(1, Example3_e31(url: "url1"))
    let e3 = Example3(
        field1: RoArray<Byte>([0, 1, 9]),
        field4: field4,
        field5: MapField<String, Example3_e31>([("k2", Example3_e31(url: "url2"))]),
        field6: Int64.Max,
        field7: UInt64.Max
    )
    let bytes = e3.pack()

    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    e3.toJson(writer)
    writer.flush()
    let json = readString(buf)
    println(bytes)
    println(json)

    @Assert(json,Bytes2Message2Json<Example3>(bytes))
    @Assert(bytes,Json2Message2Bytes<Example3>(json))
}

@Test
public func json8(): Unit {
    let e3 = Computer()
    let bytes = e3.pack()

    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    e3.toJson(writer)
    writer.flush()
    let json = readString(buf)
    println(bytes)
    println(json)

    let bytes1 = Json2Message2Bytes<Computer>(json)
    @Assert(json,Bytes2Message2Json<Computer>(bytes))
    @Assert(bytes,bytes1)
}

@Test
public func json9(): Unit {
    let e3 = Computer(
        cpu: pkg_p0_p1.CPU(
            name: "namn",
            frequency: 10
        )
    )
    let bytes = e3.pack()

    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    e3.toJson(writer)
    writer.flush()
    let json = readString(buf)

    println(bytes)
    println(json)

    let bytes1 = Json2Message2Bytes<Computer>(json)
    println(bytes1)
    @Assert(bytes,bytes1)

    let json1 = Bytes2Message2Json<Computer>(bytes)
    @Assert(json,json1)
}

@Test
public func json10(): Unit {
    let pb = t5(
        field1: [[9u8],[9u8]]
    )
    let bytes = pb.pack()

    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    pb.toJson(writer)
    writer.flush()
    let json = readString(buf)

    println(bytes)
    println(json)

    let bytes1 = Json2Message2Bytes<t5>(json)
    println(bytes1)
    @Assert(bytes,bytes1)

    let json1 = Bytes2Message2Json<t5>(bytes)
    @Assert(json,json1)
}
