package gen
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
public func protoCamelCase(snakeCase: String): String {
    /*   let capNext = false
    let b = []
    for (let i = 0; i < snakeCase.length; i++) {
    let c = snakeCase.charAt(i)
    match (c) {
      case "_"=>
        capNext = true

      case "0"| "1"| "2"| "3"| "4"| "5"| "6"| "7"| "8"| "9"=>
        b.push(c)
        capNext = false
      case _=>
        if (capNext) {
          capNext = false
          c = c.toUpperCase()
        }
        b.push(c)
    }
    }
    return b.join("") */
    throw Exception()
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
