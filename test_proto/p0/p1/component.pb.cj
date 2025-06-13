package p0.p1

import std.collection.*
import protobuf.*
import protobuf.gen.*
public let file_component: DescFile = fileDesc("Cg9jb21wb25lbnQucHJvdG8SBXAwLnAxIjcKA0NQVRISCgROYW1lGAEgASgJUgROYW1lEhwKCUZyZXF1ZW5jeRgCIAEoA1IJRnJlcXVlbmN5QhdaFXByb3RvYnVmL2ltcG9ydDtwcm90b0q3AQoGEgQAAAcBCggKAQwSAwAAEgoICgEIEgMBACwKCQoCCAsSAwEALAoICgECEgMCAA4KCgoCBAASBAQABwEKCgoDBAABEgMECAsKCwoEBAACABIDBQISCgwKBQQAAgAFEgMFAggKDAoFBAACAAESAwUJDQoMCgUEAAIAAxIDBRARCgsKBAQAAgESAwYCFgoMCgUEAAIBBRIDBgIHCgwKBQQAAgEBEgMGCBEKDAoFBAACAQMSAwYUFWIGcHJvdG8z", [])

public let CPUSchema: DescMessage = messageDesc<CPU>(file_component, 0, [])

public class CPU <: Message {
    private var p_name: ?String
    private var p_frequency: ?Int64

    public init(
        name!: String = "",
        frequency!: Int64 = 0
    ) {
        this.p_name = name
        this.p_frequency = frequency
    }

    public mut prop name: String { get() { p_name.getOrThrow() } set(_v) { p_name = _v; } }

    public mut prop frequency: Int64 { get() { p_frequency.getOrThrow() } set(_v) { p_frequency = _v; } }
}
