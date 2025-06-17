package p0

import std.collection.*
import protobuf.*
import p0.p1 as pkg_p0_p1
import p0.p1.*
import protobuf.gen.*
public let file_computer: DescFile = fileDesc("Cg5jb21wdXRlci5wcm90bxICcDAaD2NvbXBvbmVudC5wcm90byI8CghDb21wdXRlchISCgRuYW1lGAEgASgJUgRuYW1lEhwKA2NwdRgCIAEoCzIKLnAwLnAxLkNQVVIDY3B1IjcKA0NQVRISCgROYW1lGAEgASgJUgROYW1lEhwKCUZyZXF1ZW5jeRgCIAEoA1IJRnJlcXVlbmN5KiIKCVBob25lVHlwZRIKCgZNT0JJTEUQABIJCgVGSVhFRBABQhdaFXByb3RvYnVmL2ltcG9ydDtwcm90b0qyAwoGEgQAABIBCggKAQwSAwAAEgoICgEIEgMBACwKCQoCCAsSAwEALAoICgECEgMCAAsKCQoCAwASAwMAGQoKCgIEABIEBQAIAQoKCgMEAAESAwUIEAoLCgQEAAIAEgMGAhIKDAoFBAACAAUSAwYCCAoMCgUEAAIAARIDBgkNCgwKBQQAAgADEgMGEBEKCwoEBAACARIDBwIUCgwKBQQAAgEGEgMHAgsKDAoFBAACAQESAwcMDwoMCgUEAAIBAxIDBxITCgoKAgQBEgQKAA0BCgoKAwQBARIDCggLCgsKBAQBAgASAwsCEgoMCgUEAQIABRIDCwIICgwKBQQBAgABEgMLCQ0KDAoFBAECAAMSAwsQEQoLCgQEAQIBEgMMAhYKDAoFBAECAQUSAwwCBwoMCgUEAQIBARIDDAgRCgwKBQQBAgEDEgMMFBUKCgoCBQASBA8AEgEKCgoDBQABEgMPBQ4KCwoEBQACABIDEAgTCgwKBQUAAgABEgMQCA4KDAoFBQACAAISAxAREgoLCgQFAAIBEgMRCBIKDAoFBQACAQESAxEIDQoMCgUFAAIBAhIDERARYgZwcm90bzM", [file_component])

public let ComputerSchema: DescMessage = messageDesc<Computer>(file_computer, 0, [])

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

    public func setName(v:String): Unit { this.name = v }

}

public let CPUSchema: DescMessage = messageDesc<CPU>(file_computer, 1, [])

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

    public func setName(v:String): Unit { this.name = v }

}

public enum PhoneType <: Enum<PhoneType> {
    MOBILE | FIXED

    public func value(): Int32 {
        match(this) {
            case MOBILE => 0
            case FIXED => 1
        }
    }

    public func toString(): String {
        match(this) {
            case MOBILE => "MOBILE"
            case FIXED => "FIXED"
        }
    }

    public operator func==(value: PhoneType) {
        match((this, value)) {
            case (MOBILE, MOBILE) => true
            case (FIXED, FIXED) => true
            case _ => false
        }
    }

    public func isEmpty() { match (this) { case MOBILE => true case _ => false } }

    public static func empty(): PhoneType { MOBILE }

    public static func parse(value: Int32): PhoneType {
        match(value) {
            case 0 => MOBILE
            case 1 => FIXED
            case _ => throw InvalidEnumValueException("PhoneType", value)
        }
    }

    public static func parse(value: String): PhoneType {
        match(value) {
            case "MOBILE" => MOBILE
            case "FIXED" => FIXED
            case _ => throw UnmatchedEnumStringException("PhoneType", value)
        }
    }
}
