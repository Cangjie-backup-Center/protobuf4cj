package p0

import protobuf.*
import std.reflect.*
import std.io.*
import stdx.encoding.json.stream.*
import stdx.encoding.json.*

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
    let e2 = Example2(field1: 'field1', field2: -32, field3: 64, field4: MapField<UInt64, Int32>([(64, -32), (1, -1)]))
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
    let json='{"k":"v"}'
    let r = JsonReader(ByteBuffer(json.toArray()))
    r.startObject()
    println(r.readName())
    r.readValue<String>()
    r.endObject()
}