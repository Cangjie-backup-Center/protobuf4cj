package p0.p1

import std.collection.*
import protobuf.*
import protobuf.gen.*

public let file_component_proto: DescFile = fileDesc("Cg9jb21wb25lbnQucHJvdG8SBXAwLnAxIjcKA0NQVRISCgROYW1lGAEgASgJUgROYW1lEhwKCUZyZXF1ZW5jeRgCIAEoA1IJRnJlcXVlbmN5QhdaFXByb3RvYnVmL2ltcG9ydDtwcm90b0q3AQoGEgQAAAcBCggKAQwSAwAAEgoICgEIEgMBACwKCQoCCAsSAwEALAoICgECEgMCAA4KCgoCBAASBAQABwEKCgoDBAABEgMECAsKCwoEBAACABIDBQISCgwKBQQAAgAFEgMFAggKDAoFBAACAAESAwUJDQoMCgUEAAIAAxIDBRARCgsKBAQAAgESAwYCFgoMCgUEAAIBBRIDBgIHCgwKBQQAAgEBEgMGCBEKDAoFBAACAQMSAwYUFWIGcHJvdG8z", [])

public let CPUSchema: DescMessage = messageDesc<CPU>(file_component_proto, 0, [])

//@InteropV2[ArkTS]
public class CPU <: Message {
    public var name: String
    public var frequency: Int64

    public init(
        name!: String = "",
        frequency!: Int64 = 0
    ) {
        this.name = name
        this.frequency = frequency
    }

    public func set__name(v:String): Unit { this.name = v }
    public func pack(): Array<Byte>{
        toBinary<CPU>(CPUSchema, this)
    }

    public static func empty(): CPU { CPU() }
}
//@InteropV2[ArkTS]
public func CPUUnpack(bytes: Array<Byte>): CPU {
    fromBinary<CPU>(CPUSchema, bytes /*tomsg*/)
}
