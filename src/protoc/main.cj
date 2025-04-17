/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights resvered.
 */
package protoc

import std.os.process.*
import std.fs.*
import std.core.StringBuilder as StringBuilder0

@When[os == "Windows"]
foreign func _setmode(fd: IntNative, mode: IntNative): IntNative

@When[os != "Windows"]
func _setmode(fd: IntNative, mode: IntNative): Unit {}

main() {
    // 1. 从标准输入读取二进制数据
    unsafe {
        _setmode(0, 0x8000) //设置windows标准输入为二进制模式
    }
    let input = ArrayList<Byte>()
    let buffer = Array<Byte>(1024, item: 0)
    let stdIn = Process.current.stdIn
    var len = stdIn.read(buffer)
    while (len > 0) {
        input.appendAll(buffer[..len])
        len = stdIn.read(buffer)
    }

    let output = cj_generator(unsafe { input.getRawArray()[..input.size] })

    let stdOut = Process.current.stdOut
    stdOut.write(output)
    stdOut.flush()
}

func log<T>(ss: Array<T>): Unit where T <: ToString {
    for (s in ss) {
        eprintln(s.toString())
    }
}

class StringBuilder {
    var sb: StringBuilder0 = StringBuilder0()
    func append(s: String) {
        if (s.contains(": PbMessage<CPU>")) {
            log(s)
            Exception().printStackTrace()
        }
        sb.append(s)
    }
    func toString(): String {
        return sb.toString()
    }
}

extend FieldDescriptorProto {
    prop shortTypeName: String {
        get() {
            let fullname = this.typeName
            let arr = fullname.split(".")
            if (arr.size == 1) {
                return fullname
            }
            if (arr.size == 2) {
                return "pkg_${arr[0]}.${arr[1]}"
            }
            let pkg = arr[..arr.size - 1] |> collectString<String>(delimiter: "_")
            return "pkg_${pkg}.${arr[arr.size - 1]}"
        }
    }
}

func shortTypeName(fullname: String): String {
    let arr = fullname.split(".")
    if (arr.size == 1) {
        return fullname
    }
    if (arr.size == 2) {
        return fullname
    }
    return "${arr[arr.size - 2]}.${arr[arr.size - 1]}"
}

// class Config {
//     static var slimcode = true
// }
