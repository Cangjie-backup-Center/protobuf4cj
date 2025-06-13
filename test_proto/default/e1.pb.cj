package default

import std.collection.*
import protobuf.*

public class Person1 {
    private var p_name: String
    private var p_id: Int32
    private var p_email: String

    public init(
        name!: String = "",
        id!: Int32 = Int32(0),
        email!: String = ""
    ) {
        this.p_name = name
        this.p_id = id
        this.p_email = email
    }

    public mut prop name: String { get() { p_name } set(_v) { p_name = _v; } }

    public mut prop id: Int32 { get() { p_id } set(_v) { p_id = _v; } }

    public mut prop email: String { get() { p_email } set(_v) { p_email = _v; } }
}
