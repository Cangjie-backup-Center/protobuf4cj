package protobuf.gen

public let file_example = fileDesc(
    "Cg1leGFtcGxlLnByb3RvEgJwMCLaAQoGUGVyc29uEgwKBG5hbWUYASABKAkSCgoCaWQYAiABKAUSDQoFZW1haWwYAyABKAkSGQoGcGhvbmVzGAQgAygLMgkucDAuUGhvbmUSKQoOc29jaWFsQWNjb3VudHMYBSADKAsyES5wMC5Tb2NpYWxBY2NvdW50Ei4KCmFzc29jaWF0ZXMYBiADKAsyGi5wMC5QZXJzb24uQXNzb2NpYXRlc0VudHJ5GjEKD0Fzc29jaWF0ZXNFbnRyeRILCgNrZXkYASABKAkSDQoFdmFsdWUYAiABKAk6AjgBIj8KBVBob25lEiEKCXBob25lVHlwZRgBIAEoDjIOLnAwLlBob25lVHlwZTASEwoLcGhvbmVOdW1iZXIYAiABKAkiOgoNU29jaWFsQWNjb3VudBIMCgJxcRgBIAEoCUgAEhAKBndlY2hhdBgCIAEoCUgAQgkKB2FjY291bnQiGAoHRXhhbXBsZSINCgRLaW5kEgUKAUEQACIbCgFBEhYKBGtpbmQYASADKA4yCC5wMC5LaW5kKi8KClBob25lVHlwZTASCwoHTU9CSUxFMBAAEgkKBUhPTUUxEAESCQoFV09SSzIQAioOCgRLaW5kEgYKAktBEABiBnByb3RvMw"
)
public let PersonSchema = messageDesc(file_example, 0)
public let PhoneSchema = messageDesc(file_example, 1)
public let SocialAccountSchema = messageDesc(file_example, 2)
public let ExampleSchema = messageDesc(file_example, 3)
public let Example_KindSchema = enumDesc(file_example, 3, 0)

// public let Example_Kind = tsEnum(Example_KindSchema)

public let ASchema = messageDesc(file_example, 4)
public let PhoneType0Schema = enumDesc(file_example, 0)

// public let PhoneType0 = tsEnum(PhoneType0Schema)

public let KindSchema = enumDesc(file_example, 1)

// public let Kind = tsEnum(KindSchema)

public let file_component = fileDesc(
    "Cg9jb21wb25lbnQucHJvdG8SBXAwLnAxIiYKA0NQVRIMCgROYW1lGAEgASgJEhEKCUZyZXF1ZW5jeRgCIAEoA0IXWhVwcm90b2J1Zi9pbXBvcnQ7cHJvdG9iBnByb3RvMw"
)
public let CPUSchema = messageDesc(file_component, 0)
public let file_computer = fileDesc(
    "Cg5jb21wdXRlci5wcm90bxICcDAiMQoIQ29tcHV0ZXISDAoEbmFtZRgBIAEoCRIXCgNjcHUYAiABKAsyCi5wMC5wMS5DUFUiJgoDQ1BVEgwKBE5hbWUYASABKAkSEQoJRnJlcXVlbmN5GAIgASgDKiIKCVBob25lVHlwZRIKCgZNT0JJTEUQABIJCgVGSVhFRBABQhdaFXByb3RvYnVmL2ltcG9ydDtwcm90b2IGcHJvdG8z",
    [file_component])
public let ComputerSchema = messageDesc(file_computer, 0)
public let CPUSchema1 = messageDesc(file_computer, 1)
public let PhoneTypeSchema = enumDesc(file_computer, 0)

// public let PhoneType = tsEnum(PhoneTypeSchema)

public let file_e1 = fileDesc(
    "CghlMS5wcm90byIyCgdQZXJzb24xEgwKBG5hbWUYASABKAkSCgoCaWQYAiABKAUSDQoFZW1haWwYAyABKAliBnByb3RvMw")
public let Person1Schema = messageDesc(file_e1, 0)

@Test
func test_PersonSchema(): Unit {
    logDescMessage(PersonSchema)
}

@Test
func test_SocialAccountSchema(): Unit {
    // logDescMessage(SocialAccountSchema)
    println('1.0 ${SocialAccountSchema}')
    println('1.1 ${SocialAccountSchema.kind}')
    println('1.2 ${SocialAccountSchema.typeInfo}')
    println('1.3 ${SocialAccountSchema.typeName}')
    println('1.4 ${SocialAccountSchema.name}')
    println('1.5 ${SocialAccountSchema.file}')
    println('1.6 ${SocialAccountSchema.parent}')
    println('1.7 ${SocialAccountSchema.fields}')
    println('1.8 ${SocialAccountSchema.field}')
    println('1.8.1 ${SocialAccountSchema.field['qq'].proto}')
    println('1.9 ${SocialAccountSchema.oneofs}')
    println('1.10 ${SocialAccountSchema.members}')
    println('1.11 ${SocialAccountSchema.nestedEnums}')
    println('1.12 ${SocialAccountSchema.nestedMessages}')
    println('1.13 ${SocialAccountSchema.nestedExtensions}')
    println('1.14 ${SocialAccountSchema.deprecated}')
    println('1.15 ${SocialAccountSchema.proto}')
}
