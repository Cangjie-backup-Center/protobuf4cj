package p0

import protobuf.SimpleReader
import std.reflect.*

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
