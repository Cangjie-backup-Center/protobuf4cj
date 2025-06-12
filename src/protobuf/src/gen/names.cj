package protobuf.gen
/* 
public func qualifiedName(desc: AnyDesc) {
  match (desc) {
    case "field"| "oneof"| "rpc"=>
      return desc.parent.typeName + "." + desc.name
    case "enum_value"=> {
      let p = desc.parent.parent
        ? desc.parent.parent.typeName
        : desc.parent.file.proto.package
      return p + (p.length > 0 ? "." : "") + desc.name
    }
    case "service"| "message"| "enum"| "extension"=>
      return desc.typeName
    case "file"=>
      return desc.proto.name
  }
}
 */

/**
 * Converts snake_case to protoCamelCase according to the convention
 * used by protoc to convert a field name to a JSON name.
 */
@OverflowWrapping
public func protoCamelCase(snakeCase: String): String {
    var capNext = false
    let b = ArrayList<Byte>()
    for (i in 0..snakeCase.size) {
        var c = snakeCase[i]
        match (c) {
            case b'_' => capNext = true
            case b'0' | b'1' | b'2' | b'3' | b'4' | b'5' | b'6' | b'7' | b'8' | b'9' =>
                b.add(c)
                capNext = false
            case _ =>
                if (capNext) {
                    capNext = false
                    c = UInt8(UInt32(Rune(c).toAsciiUpperCase()))
                }
                b.add(c)
        }
    }
    return unsafe { String.fromUtf8Unchecked(b.getRawArray()[..b.size]) }
}

/**
 * Names that cannot be used for object properties because they are reserved
 * by built-in JavaScript properties.
 */
let reservedObjectProperties = HashSet(
    [
        // names reserved by JavaScript
        "constructor",
        "toString",
        "toJSON",
        "valueOf"
    ]
)

/**
 * Escapes names that are reserved for ECMAScript built-in object properties.
 *
 * Also see safeIdentifier() from @bufbuild/protoplugin.
 */
public func safeObjectProperty(name: String): String {
    return if (reservedObjectProperties.contains(name)) {
        name + "$"
    } else {
        name
    }
}
