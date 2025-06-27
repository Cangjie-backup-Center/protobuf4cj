package p0

@Test
public func t1(): Unit {
    let p = Person.fromBytes([])
    p.name = "asd"
    println(p.pack())
}
