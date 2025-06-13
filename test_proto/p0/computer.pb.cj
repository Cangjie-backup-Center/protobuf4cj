package p0

import std.collection.*
import protobuf.*
import p0.p1 as pkg_p0_p1
import p0.p1.*

public class Computer {
    private var p_name: String
    private var p_cpu: pkg_p0_p1.CPU

    public init(
        name!: String = "",
        cpu!: ?pkg_p0_p1.CPU = None
    ) {
        this.p_name = name
        this.p_cpu = (cpu)
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; } }

    public mut prop cpu: pkg_p0_p1.CPU { get() { p_cpu.getOrDefault(this) } set(_v) { p_cpu.set(this, _v); } }
}

public class CPU {
    private var p_name: String
    private var p_frequency: Int64

    public init(
        name!: String = "",
        frequency!: Int64 = 0
    ) {
        this.p_name = name
        this.p_frequency = frequency
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; } }

    public mut prop frequency: Int64 { get() { p_frequency } set(_v) { p_frequency = _v; } }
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
