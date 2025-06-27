package p0

import std.collection.*
import protobuf.*
import p0.p1 as pkg_p0_p1
import p0.p1.*
import protobuf.gen.*

public let file_computer_proto: DescFile = fileDesc("Cg5jb21wdXRlci5wcm90bxICcDAaD2NvbXBvbmVudC5wcm90byI8CghDb21wdXRlchISCgRuYW1lGAEgASgJUgRuYW1lEhwKA2NwdRgCIAEoCzIKLnAwLnAxLkNQVVIDY3B1IjcKA0NQVRISCgROYW1lGAEgASgJUgROYW1lEhwKCUZyZXF1ZW5jeRgCIAEoA1IJRnJlcXVlbmN5KiIKCVBob25lVHlwZRIKCgZNT0JJTEUQABIJCgVGSVhFRBABQhdaFXByb3RvYnVmL2ltcG9ydDtwcm90b0qyAwoGEgQAABIBCggKAQwSAwAAEgoICgEIEgMBACwKCQoCCAsSAwEALAoICgECEgMCAAsKCQoCAwASAwMAGQoKCgIEABIEBQAIAQoKCgMEAAESAwUIEAoLCgQEAAIAEgMGAhIKDAoFBAACAAUSAwYCCAoMCgUEAAIAARIDBgkNCgwKBQQAAgADEgMGEBEKCwoEBAACARIDBwIUCgwKBQQAAgEGEgMHAgsKDAoFBAACAQESAwcMDwoMCgUEAAIBAxIDBxITCgoKAgQBEgQKAA0BCgoKAwQBARIDCggLCgsKBAQBAgASAwsCEgoMCgUEAQIABRIDCwIICgwKBQQBAgABEgMLCQ0KDAoFBAECAAMSAwsQEQoLCgQEAQIBEgMMAhYKDAoFBAECAQUSAwwCBwoMCgUEAQIBARIDDAgRCgwKBQQBAgEDEgMMFBUKCgoCBQASBA8AEgEKCgoDBQABEgMPBQ4KCwoEBQACABIDEAgTCgwKBQUAAgABEgMQCA4KDAoFBQACAAISAxAREgoLCgQFAAIBEgMRCBIKDAoFBQACAQESAxEIDQoMCgUFAAIBAhIDERARYgZwcm90bzM", [file_component_proto])

public let ComputerSchema: DescMessage = messageDesc<Computer>(file_computer_proto, 0, [])

//@InteropV2[ArkTS]
public class Computer <: Message {
    public var name: String
    public var cpu: pkg_p0_p1.CPU

    public init(
        name!: String = "",
        cpu!: pkg_p0_p1.CPU = pkg_p0_p1.CPU()
    ) {
        this.name = name
        this.cpu = cpu
    }

    public func set__name(v:String): Unit { this.name = v }
    public func pack(): Array<Byte>{
        toBinary<Computer>(ComputerSchema, this)
    }

    public static func empty(): Computer { Computer() }
}
//@InteropV2[ArkTS]
public func ComputerUnpack(bytes: Array<Byte>): Computer {
    fromBinary<Computer>(ComputerSchema, bytes /*tomsg*/)
}

public let CPUSchema: DescMessage = messageDesc<CPU>(file_computer_proto, 1, [])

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

public type PhoneType = Int32
//@InteropV2[ArkTS] //enum value
public const PhoneType__MOBILE: Int32 = 0
//@InteropV2[ArkTS] //enum value
public const PhoneType__FIXED: Int32 = 1
