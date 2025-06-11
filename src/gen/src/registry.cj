package gen

interface Registry <: Iterable<Desc> {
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

interface FileRegistry <: Registry {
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
