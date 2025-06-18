package protobuf.gen

public interface Registry <: Iterable<Desc> {
    prop kind: String {
        get() {
            "registry"
        }
    }
    func get(typeName: String): ?Desc // DescMessage | DescEnum | DescExtension | DescService | None
    func getMessage(typeName: String): ?DescMessage
    func getEnum(typeName: String): ?DescEnum
    // func getExtension(typeName) :?DescExtension
    // func getExtensionFor(extendee: DescMessage,no: Int): ?DescExtension 
    // func getService(typeName) :?DescService
}

public interface FileRegistry <: Registry {
    prop files: Collection<DescFile>
    func getFile(fileName: String): ?DescFile
}

class BaseRegistry <: FileRegistry {
    public prop kind: String {
        get() {
            "registry"
        }
    }
    let types: HashMap<String, Desc> = HashMap() // DescMessage | DescEnum | DescExtension | DescService
    let extendees: HashMap<String, HashMap<Int, DescExtension>> = HashMap()
    let files_ = HashMap<String, DescFile>()
    public func iterator(): Iterator<Desc> {
        return types.values().iterator()
    }
    public prop files: Collection<DescFile> {
        get() {
            return files_.values()
        }
    }
    public func addFile(file: DescFile, skipTypes: ?Bool, withDeps: ?Bool): Unit {
        files_.add(file.proto.name, file)
        if (!(skipTypes ?? false)) {
            for (typ in nestedTypes(file)) {
                this.add(typ)
            }
        }
        if (withDeps ?? false) {
            for (f in file.dependencies) {
                this.addFile(f, skipTypes, withDeps)
            }
        }
    }
    public func add(desc: Desc): Unit {
        if (let Some(desc) <- (desc as DescExtension)) {
            let numberToExt = extendees.get(desc.extendee.typeName) ??
                {
                =>
                let v = HashMap<Int, DescExtension>()
                extendees.add(
                    desc.extendee.typeName,
                    // biome-ignore lint/suspicious/noAssignInExpressions: no
                    v
                )
                v
            }()
            numberToExt.add(desc.number, desc)
        }
        types.add(desc.typeName, desc)
    }
    public func getFile(fileName: String): ?DescFile {
        return files_.get(fileName)
    }
    public func get(typeName: String): ?Desc {
        return types.get(typeName)
    }
    public func getMessage(typeName: String): ?DescMessage {
        let t = types.get(typeName) ?? return None
        return t as DescMessage
    }
    public func getEnum(typeName: String): ?DescEnum {
        let t = types.get(typeName) ?? return None
        return t as DescEnum
    }
    public func getExtension(typeName: String): ?DescExtension {
        let t = types.get(typeName) ?? return None
        return t as DescExtension
    }
    public func getExtensionFor(
        extendee: DescMessage,
        no: Int
    ): ?DescExtension {
        return extendees.get(extendee.typeName)?.get(no) ?? None
    }
    public func getService(typeName: String): ?DescService {
        let t = types.get(typeName) ?? return None
        return t as DescService
    }
}

class CreateFileRegistryBuilder {
    CreateFileRegistryBuilder(
        let registry: BaseRegistry,
        let input: FileDescriptorProto,
        let seen: HashSet<String>,
        let resolveDesc!: ?(String) -> ?DescFile = None,
        let resolveProto!: ?(String) -> ?FileDescriptorProto = None
    ) {}
    func recurseDeps(file: FileDescriptorProto): ArrayList<FileDescriptorProto> {
        let deps = ArrayList<FileDescriptorProto>()
        for (protoFileName in file.dependency) {
            if (registry.getFile(protoFileName).isSome()) {
                continue
            }
            if (seen.contains(protoFileName)) {
                continue
            }
            if (let Some(resolve) <- resolveDesc) {
                let dep = resolve(protoFileName) ?? throw Exception(
                    'Unable to resolve ${protoFileName}, imported by ${file.name}')
                registry.addFile(dep, false, true)
            } else if (let Some(resolve) <- resolveProto) {
                let dep = resolve(protoFileName) ?? throw Exception(
                    'Unable to resolve ${protoFileName}, imported by ${file.name}')
                seen.add(dep.name)
                deps.add(dep)
            }
        }
        for (i in 0..deps.size) {
            let d = deps[i]
            let arr = recurseDeps(d)
            deps.add(all: arr)
        }
        return deps
    }
    func build(): FileRegistry {
        let arr = recurseDeps(input)
        arr.reverse()
        arr.add(input)
        for (file in arr) {
            addFile(file, registry)
        }
        return registry
    }
}

public func createFileRegistry(
    fileDescriptorProto: FileDescriptorProto,
    resolve: (protoFileName: String) -> ?DescFile
): FileRegistry {
    let builder = CreateFileRegistryBuilder(createBaseRegistry(), fileDescriptorProto, HashSet<String>(),
        resolveDesc: resolve)
    return builder.build()
}

public func createFileRegistry(
    fileDescriptorProto: FileDescriptorProto,
    resolve: (protoFileName: String) -> ?FileDescriptorProto
): FileRegistry {
    let builder = CreateFileRegistryBuilder(createBaseRegistry(), fileDescriptorProto, HashSet<String>(),
        resolveProto: resolve)
    return builder.build()
}

func createBaseRegistry(): BaseRegistry {
    BaseRegistry()
}

/**
 * Create a descriptor for a file, add it to the registry.
 */
func addFile(proto: FileDescriptorProto, reg: BaseRegistry): Unit {
    let file = DescFile()
    file.proto = proto
    if (proto.hasOptions) {
        file.deprecated = proto.options.deprecated
    }
    // file.edition = getFileEdition(proto)
    file.name = proto.name.trimEnd(".proto")
    file.dependencies = findFileDependencies(proto, reg)

    let mapEntriesStore = HashMap<String, DescMessage>()
    let mapEntries = FileMapEntries(mapEntriesStore)

    for (enumProto in proto.enumType) {
        addEnum(enumProto, file, None, reg)
    }
    for (messageProto in proto.messageType) {
        addMessage(messageProto, file, None, reg, mapEntries)
    }
    for (serviceProto in proto.service) {
        addService(serviceProto, file, reg)
    }
    addExtensions(file, reg)
    for (mapEntry in mapEntriesStore.values()) {
        // to create a map field, we need access to the map entry's fields
        addFields(mapEntry, reg, mapEntries)
    }
    for (message in file.messages) {
        addFields(message, reg, mapEntries)
        addExtensions(message, reg)
    }
    reg.addFile(file, true, None)
}

/**
 * Resolve dependencies of FileDescriptorProto to DescFile.
 */
func findFileDependencies(
    proto: FileDescriptorProto,
    reg: FileRegistry
): Array<DescFile> {
    return proto.dependency |>
        map {
        wantName =>
        let dep = reg.getFile(wantName) ?? throw Exception('Cannot find ${wantName}, imported by ${proto.name}')
        return dep
    } |> collectArray
}

/**
 * Stores map entries - messages for map fields synthesized by the compiler.
 * We need to track them while we create a DescFile from a FileDescriptorProto.
 */
class FileMapEntries {
    FileMapEntries(let mapEntriesStore: HashMap<String, DescMessage>) {}
    func add(desc: DescMessage): Unit {
        // assert(desc.proto.options?.mapEntry === true)
        mapEntriesStore.add(desc.typeName, desc)
    }
    func get(typeName: String): ?DescMessage {
        return mapEntriesStore.get(typeName)
    }
}

/**
 * Create descriptors for extensions, and add them to the message / file,
 * and to our cart.
 * Recurses into nested types.
 */
func addExtensions(desc: Desc, reg: BaseRegistry): Unit {
    match (desc) {
        case desc: DescFile => for (proto in desc.proto.extension) {
            let ext = newField(proto, desc, reg)
            desc.extensions.add(ext)
            reg.add(ext)
        }
        case desc: DescMessage =>
            for (proto in desc.proto.extension) {
                let ext = newField(proto, desc, reg)
                desc.nestedExtensions.add(ext)
                reg.add(ext)
            }
            for (message in desc.nestedMessages) {
                addExtensions(message, reg)
            }
        case _ => ()
    }
}
/**
 * Create descriptors for fields and oneof groups, and add them to the message.
 * Recurses into nested types.
 */
func addFields(
    message: DescMessage,
    reg: Registry,
    mapEntries: FileMapEntries
): Unit {
    let allOneofs: Array<DescOneof> = message.proto.oneofDecl |> map {
        proto => newOneof(proto, message)
    } |> collectArray
    let oneofsSeen = HashSet<DescOneof>()
    for (proto in message.proto.field) {
        let oneof = findOneof(proto, allOneofs)
        let field = newField(proto, message, reg, oneof, mapEntries)
        message.fields.add(field)
        message.field[field.localName] = field
        if (let Some(oneof) <- oneof) {
            oneof.fields.add(field)
            if (!oneofsSeen.contains(oneof)) {
                oneofsSeen.add(oneof)
                message.members.add(oneof)
            }
        } else {
            message.members.add(field)
        }
    }
    allOneofs |> filter {o => oneofsSeen.contains(o)} |> forEach {oneof => message.oneofs.add(oneof)}
    for (child in message.nestedMessages) {
        addFields(child, reg, mapEntries)
    }
}

/**
 * Create a descriptor for an enumeration, and add it our cart and to the
 * parent type, if any.
 */
func addEnum(
    proto: EnumDescriptorProto,
    file: DescFile,
    parent: ?DescMessage,
    reg: BaseRegistry
): Unit {
    let sharedPrefix = findEnumSharedPrefix(proto.name, proto.value)
    let desc = DescEnum()
    desc.proto = proto
    if (proto.hasOptions) {
        desc.deprecated = proto.options.deprecated
    }
    desc.file = file
    desc.parent = parent
    desc.name = proto.name
    desc.typeName_ = makeTypeName(proto.name, parent, file)
    desc.sharedPrefix = sharedPrefix

    // desc.open_ = isEnumOpen(desc) // TODO
    reg.add(desc)
    for (p in proto.value) {
        let name = p.name
        let ev = DescEnumValue()
        ev.proto = p
        if (proto.hasOptions) {
            ev.deprecated = p.options.deprecated
        }
        ev.parent = desc
        ev.name = name
        ev.localName = safeObjectProperty(
            if (let Some(sharedPrefix) <- sharedPrefix) {
                name[sharedPrefix.size..]
            } else {
                name
            })
        ev.number = p.number
        desc.value[p.number] = ev
        desc.values.add(ev)
    }
    (parent?.nestedEnums ?? file.enums).add(desc)
}

/**
 * Create a descriptor for a message, including nested types, and add it to our
 * cart. Note that this does not create descriptors fields.
 */
func addMessage(
    proto: DescriptorProto,
    file: DescFile,
    parent: ?DescMessage,
    reg: BaseRegistry,
    mapEntries: FileMapEntries
): Unit {
    let desc = DescMessage()
    desc.proto = proto
    if (proto.hasOptions) {
        file.deprecated = proto.options.deprecated
    }
    desc.file = file
    desc.parent = parent
    desc.name = proto.name
    desc.typeName_ = makeTypeName(proto.name, parent, file)

    if (proto.hasOptions && proto.options.mapEntry) {
        mapEntries.add(desc)
    } else {
        (parent?.nestedMessages ?? file.messages).add(desc)
        reg.add(desc)
    }
    for (enumProto in proto.enumType) {
        addEnum(enumProto, file, desc, reg)
    }
    for (messageProto in proto.nestedType) {
        addMessage(messageProto, file, desc, reg, mapEntries)
    }
}

/**
 * Create a descriptor for a service, including methods, and add it to our
 * cart.
 */
func addService(
    proto: ServiceDescriptorProto,
    file: DescFile,
    reg: BaseRegistry
): Unit {
    /* let desc: DescService = {
    kind: "service",
    proto,
    if (proto.hasOptions) {
        desc.deprecated = proto.options.deprecated
    }
    file,
    name: proto.name,
    typeName: makeTypeName(proto, None, file),
    methods: [],
    method: {},
    toString(): String {
      return 'service ${this.typeName}'
    },
    }
    file.services.add(desc)
    reg.add(desc)
    for (methodProto in proto.method) {
    let method = newMethod(methodProto, desc, reg)
    desc.methods.add(method)
    desc.method[method.localName] = method
    } */
    throw Exception()
}

/**
 * Create a descriptor for a oneof group.
 */
func newOneof(proto: OneofDescriptorProto, parent: DescMessage): DescOneof {
    let d = DescOneof()
    d.proto = proto
    d.parent = parent
    d.localName = protoCamelCase(proto.name)
    d
}

/**
 * Create a descriptor for a field.
 */
// func newField(
//     proto: FieldDescriptorProto,
//     parent: DescMessage,
//     reg: Registry,
//     oneof: ?DescOneof,
//     mapEntries: FileMapEntries
// ): DescField {
//     throw Exception()
// }

/**
 * Create a descriptor for an extension field.
 */
func newField(
    proto: FieldDescriptorProto,
    parent: Desc /* DescFile | DescMessage */ ,
    reg: Registry
): DescExtension {
    throw Exception()
}

func newField(
    proto: FieldDescriptorProto,
    parentOrFile: DescMessage, /* DescMessage | DescFile */
    reg: Registry,
    oneof: ?DescOneof,
    mapEntries: FileMapEntries
): DescField /* DescField | DescExtension */ {
    let isExtension = false
    //   type AllKeys =
    //     | keyof DescField
    //     | keyof DescExtension
    //     | keyof (DescField & { fieldKind: "message" })
    //     | keyof (DescField & { fieldKind: "map" })
    //     | keyof (DescField & { fieldKind: "list" })
    //     | keyof (DescField & { fieldKind: "scalar" })
    let field = DescField()
    field.proto = proto
    if (proto.hasOptions) {
        field.deprecated = proto.options.deprecated
    }
    field.name = proto.name
    field.number = proto.number
    // field.presence= getFieldPresence(proto, oneof, isExtension, parentOrFile) // TODO

    // regular field
    let parent = parentOrFile
    assert(parent.kind == "message")
    field.parent = parent
    field.oneof = oneof
    field.localName = if (oneof.isSome()) {
        protoCamelCase(proto.name)
    } else {
        safeObjectProperty(protoCamelCase(proto.name))
    }
    if (proto.hasJsonName) {
        field.jsonName = proto.jsonName
    }

    // let label: FieldDescriptorProto_Label = proto.label
    let type_: FieldDescriptorProto_Type = proto.type_
    // let jstype: ?FieldOptions_JSType = proto.options?.jstype
    if (proto.hasLabel && proto.label == LABEL_REPEATED) {
        // list or map field
        let mapEntry: ?DescMessage = if (proto.hasType && proto.type_ == TYPE_MESSAGE) {
            mapEntries.get(trimLeadingDot(proto.typeName))
        } else {
            None
        }
        if (let Some(mapEntry) <- mapEntry) {
            // map field
            field.fieldKind = "map"
            let (key, value) = findMapEntryFields(mapEntry)
            field.mapKey = key.scalar
            field.mapKind = value.fieldKind
            field.message = value.message
            field.delimitedEncoding = false // map fields are always LENGTH_PREFIXED
            field.enum_ = value.enum_
            field.scalar = value.scalar
            return field
        }
        // list field
        field.fieldKind = "list"
        match (type_) {
            case TYPE_MESSAGE | TYPE_GROUP =>
                field.listKind = "message"
                field.message = reg.getMessage(trimLeadingDot(proto.typeName))
                assert(field.message.isSome())
            // field.delimitedEncoding = isDelimitedEncoding(proto, parentOrFile)
            case TYPE_ENUM =>
                field.listKind = "enum"
                field.enum_ = reg.getEnum(trimLeadingDot(proto.typeName))
                assert(field.enum_.isSome())
            case _ =>
                field.listKind = "scalar"
                field.scalar = type_
            // field.longAsString = jstype == JS_STRING
        }
        field.packed = proto.hasOptions && proto.options.hasPacked && proto.options.packed
        return field
    }

    // singular
    match (type_) {
        case TYPE_MESSAGE | TYPE_GROUP =>
            field.fieldKind = "message"
            field.message = reg.getMessage(trimLeadingDot(proto.typeName))
            assert(field.message.isSome(), 'invalid FieldDescriptorProto: type_name ${proto.typeName} not found')
            // field.delimitedEncoding = isDelimitedEncoding(proto, parentOrFile)
            field.getDefaultValue = {=> Option<Any>.None}
        case TYPE_ENUM =>
            let enumeration = reg.getEnum(trimLeadingDot(proto.typeName))
            assert(enumeration.isSome(), 'invalid FieldDescriptorProto: type_name ${proto.typeName} not found')
            field.fieldKind = "enum"
            field.enum_ = reg.getEnum(trimLeadingDot(proto.typeName))
            field.getDefaultValue = {
                => return if (proto.hasDefaultValue) {
                    parseTextFormatEnumValue(enumeration.getOrThrow(), proto.defaultValue)
                } else {
                    Option<Any>.None
                }
            }
        case _ =>
            field.fieldKind = "scalar"
            field.scalar = type_
            // field.longAsString = jstype == JS_STRING
            field.getDefaultValue = {
                => return if (proto.hasDefaultValue) {
                    parseTextFormatScalarValue(type_, proto.defaultValue)
                } else {
                    Option<Any>.None
                }
            }
    }
    return field
}

func findOneof(
    proto: FieldDescriptorProto,
    allOneofs: Array<DescOneof>
): ?DescOneof {
    if (!proto.hasOneofIndex) {
        return None
    }
    if (proto.hasProto3Optional && proto.proto3Optional) {
        return None
    }
    let oneof = allOneofs.get(Int64(proto.oneofIndex))
    assert(
        oneof.isSome(),
        'invalid FieldDescriptorProto: oneof #${proto.oneofIndex} for field #${proto.number} not found',
    )
    return oneof
}

func makeTypeName<D>(
    proto_name: String,
    parent: ?D, /* DescMessage | DescService | None */
    file: DescFile
): String where D <: Desc {
    if (let Some(parent) <- parent) {
        '${parent.typeName}.${proto_name}'
    } else if (file.proto.hasPackage) {
        '${file.proto.package_}.${proto_name}'
    } else {
        proto_name
    }
}

/**
 * Finds a prefix shared by enum values, for example 'my_enum_' for
 * 'enum MyEnum {MY_ENUM_A=0; MY_ENUM_B=1;}'.
 */
func findEnumSharedPrefix(
    enumName: String,
    values: Collection<EnumValueDescriptorProto>
): ?String {
    let prefix = camelToSnakeCase(enumName) + "_"
    for (value in values) {
        if (!value.name.toAsciiLower().startsWith(prefix)) {
            return None
        }
        let shortName = value.name[..prefix.size]
        if (shortName.size == 0) {
            return None
        }
        let shortName0 = shortName[0]
        if (b'0' <= shortName0 && shortName0 <= b'9') {
            // identifiers must not start with numbers
            return None
        }
    }
    return prefix
}

/**
 * Converts lowerCamelCase or UpperCamelCase into lower_snake_case.
 * This is used to find shared prefixes in an enum.
 */
func camelToSnakeCase(camel: String): String {
    let arr = ArrayList<Byte>()
    arr.add(camel[0])
    for (i in 1..camel.size) {
        let b = camel[i]
        if (b'A' <= b && b <= b'Z') {
            arr.add(b'_')
        }
        arr.add(b)
    }
    return unsafe { String.fromUtf8Unchecked(arr.getRawArray()[..arr.size]).toAsciiLower() }
}

/**
 * Find the key and value fields of a synthetic map entry message.
 */
func findMapEntryFields(mapEntry: DescMessage): (DescField, DescField) {
    let key = (mapEntry.fields |> filter {f => f.number == 1} |> first).getOrThrow()
    let value = (mapEntry.fields |> filter {f => f.number == 2} |> first).getOrThrow()
    let key_scalar_value = key.scalar?.value() ?? -1
    assert(
        key.fieldKind == "scalar" && key_scalar_value != ScalarType.BYTES.value() && key_scalar_value !=
            ScalarType.FLOAT.value() && key_scalar_value != ScalarType.DOUBLE.value() && value.fieldKind != "list" &&
            value.fieldKind != "map")
    return (key, value)
}

/**
 * Remove the leading dot from a fully qualified type name.
 */
func trimLeadingDot(typeName: String): String {
    return if (typeName.startsWith(".")) {
        typeName[1..]
    } else {
        typeName
    }
}

// /**
//  * Encode the message delimited (a.k.a. proto2 group encoding), or
//  * length-prefixed?
//  */
// func isDelimitedEncoding(
//   proto: FieldDescriptorProto,
//   parent: DescMessage | DescFile
// ): Bool {
//   if (proto.type_ == TYPE_GROUP) {
//     return true
//   }
//   return (
//     DELIMITED ==
//     resolveFeature("messageEncoding", {
//       proto,
//       parent,
//     })
//   )
// }
