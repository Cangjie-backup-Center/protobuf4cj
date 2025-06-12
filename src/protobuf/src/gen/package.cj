package protobuf.gen

internal import std.collection.*
internal import std.reflect.*
internal import std.convert.*
internal import stdx.encoding.base64.*
internal import protobuf.*
internal import google.protobuf.*

public class Base64Util {
    public static func urlEncode(content: Array<UInt8>): String {
        return toBase64String(content).replace("+", "-").replace("/", "_").replace("=", "")
    }

    public static func urlEncode(content: String): String {
        return toBase64String(content.toArray()).replace("+", "-").replace("/", "_").replace("=", "")
    }

    public static func urlDecode2Byte(content: String): Array<UInt8> {
        var c = content.replace("-", "+").replace("_", "/")
        c += "=" * (4 - c.size & 3)
        return fromBase64String(c).getOrThrow()
    }

    public static func urlDecode(content: String): String {
        var c = content.replace("-", "+").replace("_", "/")
        c += "=" * (4 - c.size & 3)
        return String.fromUtf8(fromBase64String(c).getOrThrow())
    }
}

extend ArrayList<Desc> {
    func appendAll<T>(descs: Collection<T>): Unit where T <: Desc {
        for (d in descs) {
            this.add(d)
        }
    }
}

func messageDesc<T>(file: DescFile, path: Int, paths: Array<Int>): DescMessage where T <: Message {
    var desc: DescMessage = file.messages[path]
    for (i in paths) {
        desc = desc.nestedMessages[i]
    }
    desc.typeInfo = TypeInfo.of<T>()
    return desc
}

func enumDesc<T>(file: DescFile, path: Int, paths: Array<Int>): DescEnum where T <: Message {
    if (paths.size == 0) {
        return file.enums[path]
    }
    var desc: DescMessage = file.messages[path]
    for (i in paths[..paths.size - 1]) {
        desc = desc.nestedMessages[i]
    }
    let e = desc.nestedEnums[paths[paths.size - 1]]
    e.typeInfo = TypeInfo.of<T>()
    return e
}

func assert(exp: Bool): Unit {
    if (!exp) {
        throw Exception('assert fail')
    }
}

func assert(exp: Bool, msg: String): Unit {
    if (!exp) {
        throw Exception(msg)
    }
}
