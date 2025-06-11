package gen

public interface Registry <: Iterable<Desc> {
    prop kind: String {
        get() {
            "registry"
        }
    }
    func get(typeName: String): ?Desc // DescMessage | DescEnum | DescExtension | DescService | undefined
    func getMessage(typeName: String): ?DescMessage
    func getEnum(typeName: String): ?DescEnum
    // func getExtension(typeName) :?DescExtension
    // func getExtensionFor(extendee: DescMessage,no: number): ?DescExtension 
    // func getService(typeName) :?DescService
}

public interface FileRegistry <: Registry {
    prop files: Collection<DescFile>
    func getFile(fileName: String): ?DescFile
}

class BaseRegistry <: FileRegistry {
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
    // public func getExtension(typeName) :?DescExtension{
    //   let t = types.get(typeName)?? return None
    //   return if(t.kind == "extension"){t}else{None}
    // }
    // public func getExtensionFor(
    //   extendee: DescMessage,
    //   no: number,
    // ): ?DescExtension {
    //   return extendees.get(extendee.typeName)?.get(no)
    // }
    // public func getService(typeName) ?DescService{
    //   let t = types.get(typeName)?? return None
    //   return if(t.kind == "service"){t}else{None}
    // }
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
    /* 
    let types = new Map<
    string,
    DescMessage | DescEnum | DescExtension | DescService
    >()
    let extendees = new Map<string, Map<number, DescExtension>>()
    let files = new Map<string, DescFile>()
    return {
    kind: "registry",
    types,
    extendees,
    [Symbol.iterator]() {
      return types.values()
    },
    get files() {
      return files.values()
    },
    addFile(file, skipTypes, withDeps) {
      files.add(file.proto.name, file)
      if (!skipTypes) {
        for (let type of nestedTypes(file)) {
          this.add(type)
        }
      }
      if (withDeps) {
        for (let f of file.dependencies) {
          this.addFile(f, skipTypes, withDeps)
        }
      }
    },
    add(desc) {
      if (desc.kind == "extension") {
        let numberToExt = extendees.get(desc.extendee.typeName)
        if (!numberToExt) {
          extendees.add(
            desc.extendee.typeName,
            // biome-ignore lint/suspicious/noAssignInExpressions: no
            (numberToExt = new Map<number, DescExtension>()),
          )
        }
        numberToExt.add(desc.number, desc)
      }
      types.add(desc.typeName, desc)
    },
    get(typeName) {
      return types.get(typeName)
    },
    getFile(fileName) {
      return files.get(fileName)
    },
    getMessage(typeName) {
      let t = types.get(typeName)
      return t?.kind == "message" ? t : undefined
    },
    getEnum(typeName) {
      let t = types.get(typeName)
      return t?.kind == "enum" ? t : undefined
    },
    getExtension(typeName) {
      let t = types.get(typeName)
      return t?.kind == "extension" ? t : undefined
    },
    getExtensionFor(
      extendee: DescMessage,
      no: number,
    ): DescExtension | undefined {
      return extendees.get(extendee.typeName)?.get(no)
    },
    getService(typeName) {
      let t = types.get(typeName)
      return t?.kind == "service" ? t : undefined
    },
    } */
    throw Exception('TODO')
}

/**
 * Create a descriptor for a file, add it to the registry.
 */
func addFile(proto: FileDescriptorProto, reg: BaseRegistry): Unit { /* 
  let file: DescFile = {
    kind: "file",
    proto,
    deprecated: proto.options?.deprecated ?? false,
    edition: getFileEdition(proto),
    name: proto.name.replace(/\.proto$/, ""),
    dependencies: findFileDependencies(proto, reg),
    enums: [],
    messages: [],
    extensions: [],
    services: [],
    toString(): string {
      // eslint-disable-next-line @typescript-eslint/restrict-template-expressions -- we asserted above
      return `file ${proto.name}`
    },
  }
  let mapEntriesStore = new Map<string, DescMessage>()
  let mapEntries: FileMapEntries = {
    get(typeName) {
      return mapEntriesStore.get(typeName)
    },
    add(desc) {
      assert(desc.proto.options?.mapEntry === true)
      mapEntriesStore.set(desc.typeName, desc)
    },
  }
  for (let enumProto of proto.enumType) {
    addEnum(enumProto, file, undefined, reg)
  }
  for (let messageProto of proto.messageType) {
    addMessage(messageProto, file, undefined, reg, mapEntries)
  }
  for (let serviceProto of proto.service) {
    addService(serviceProto, file, reg)
  }
  addExtensions(file, reg)
  for (let mapEntry of mapEntriesStore.values()) {
    // to create a map field, we need access to the map entry's fields
    addFields(mapEntry, reg, mapEntries)
  }
  for (let message of file.messages) {
    addFields(message, reg, mapEntries)
    addExtensions(message, reg)
  }
  reg.addFile(file, true) */
    throw Exception('TODO')
}
