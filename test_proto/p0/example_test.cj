package p0
import protobuf.SimpleReader
@Test
public func t1(): Unit {
    let p = Person()
    p.unpack(SimpleReader([]))
    p.name = "asd"
    println(p.pack())
}
