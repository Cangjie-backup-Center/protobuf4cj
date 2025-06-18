package p0.p1

import std.collection.*
import protobuf.*
import protobuf.gen.*

@Test
func t1():Unit{
    println('1.0 ${PersonSchema}')
    println('1.1 ${PersonSchema.kind}')
    println('1.2 ${PersonSchema.typeInfo}')
    println('1.3 ${PersonSchema.typeName}')
    println('1.4 ${PersonSchema.name}')
    println('1.5 ${PersonSchema.file}')
    println('1.6 ${PersonSchema.parent}')
    println('1.7 ${PersonSchema.fields}')
    println('1.8 ${PersonSchema.field}')
    println('1.9 ${PersonSchema.oneofs}')
    @Assert(PersonSchema.oneofs.size,1)
    println('1.10 ${PersonSchema.members}')
    println('1.11 ${PersonSchema.nestedEnums}')
    println('1.12 ${PersonSchema.nestedMessages}')
    println('1.13 ${PersonSchema.nestedExtensions}')
    println('1.14 ${PersonSchema.deprecated}')
    println('1.15 ${PersonSchema.proto}')
}

@Test
func t2():Unit{
    let desc:DescOneof = PersonSchema.oneofs[0]
    println('1.0 ${desc}')
    println('1.1 ${desc.kind}')
    println('1.2 ${desc.name}')
    println('1.3 ${desc.localName}')
    println('1.4 ${desc.parent}')
    println('1.5 ${desc.fields}')
    println('1.6 ${desc.deprecated}')
    println('1.7 ${desc.proto}')
}