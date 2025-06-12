package gen

@Test
func t1(): Unit {
    println('1.0 ${HelloRequestSchema}')
    println('1.1 ${HelloRequestSchema.kind}')
    println('1.2 ${HelloRequestSchema.typeInfo}')
    println('1.3 ${HelloRequestSchema.typeName}')
    println('1.4 ${HelloRequestSchema.name}')
    println('1.5 ${HelloRequestSchema.file}')
    println('1.6 ${HelloRequestSchema.parent}')
    println('1.7 ${HelloRequestSchema.fields}')
    println('1.8 ${HelloRequestSchema.field}')
    println('1.9 ${HelloRequestSchema.oneofs}')
    println('1.10 ${HelloRequestSchema.members}')
    println('1.11 ${HelloRequestSchema.nestedEnums}')
    println('1.12 ${HelloRequestSchema.nestedMessages}')
    println('1.13 ${HelloRequestSchema.nestedExtensions}')
    println('1.14 ${HelloRequestSchema.deprecated}')
    println('1.15 ${HelloRequestSchema.proto}')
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
