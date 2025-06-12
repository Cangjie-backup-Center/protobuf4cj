package protobuf.gen

func logDescMessage(schema: DescMessage): Unit {
    println('1.0 ${schema}')
    println('1.1 ${schema.kind}')
    println('1.2 ${schema.typeInfo}')
    println('1.3 ${schema.typeName}')
    println('1.4 ${schema.name}')
    println('1.5 ${schema.file}')
    println('1.6 ${schema.parent}')
    println('1.7 ${schema.fields}')
    println('1.8 ${schema.field}')
    println('1.9 ${schema.oneofs}')
    println('1.10 ${schema.members}')
    println('1.11 ${schema.nestedEnums}')
    println('1.12 ${schema.nestedMessages}')
    println('1.13 ${schema.nestedExtensions}')
    println('1.14 ${schema.deprecated}')
    println('1.15 ${schema.proto}')
}

@Test
func t1(): Unit {
    logDescMessage(HelloRequestSchema)
    /* 
    1.0 message HelloRequest
    1.1 message
    1.2 Some(gen.HelloRequest)
    1.3 HelloRequest
    1.4 HelloRequest
    1.5 Some(file hello.proto)
    1.6 None
    1.7 []
    1.8 [(Name1, )]
    1.9 []
    1.10 []
    1.11 []
    1.12 []
    1.13 []
    1.14 None
    1.15 {name: "HelloRequest", field: [{name: "Name1", number: 1, label: LABEL_OPTIONAL, type: TYPE_STRING}]}
     */
}
