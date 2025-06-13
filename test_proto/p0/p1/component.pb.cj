package p0.p1

import std.collection.*
import protobuf.*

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
