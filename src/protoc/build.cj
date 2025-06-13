import std.env.*
import std.fs.*

func out(toml: String, out0: String, out1: String) {
    let bytes = File.readFrom(toml)
    var str = unsafe { String.fromUtf8Unchecked(bytes) }
    str = str.replace('output-type = \"${out0}\"', 'output-type = \"${out1}\"')
    println(str)
    File.writeTo(toml, unsafe { str.toArray() })
}

func stagePreBuild(): Int64 {
    try {
        // 将依赖库改为static
        out('../protobuf/cjpm.toml', 'dynamic', 'static')
        out('../google/cjpm.toml', 'dynamic', 'static')
    } catch (e: Exception) {
        println(e)
    }
    0
}

func stagePostBuild(): Int64 {
    try {
        // 将依赖库改回dynamic
        out('../protobuf/cjpm.toml', 'static', 'dynamic')
        out('../google/cjpm.toml', 'static', 'dynamic')
    } catch (e: Exception) {
        println(e)
    }
    0
}

main(): Int64 {
    match (getCommandLine()[1]) {
        // Add operation here with format: "pre-"/"post-" + optionName
        // case "pre-install" => stagePreInstall()
        // case "post-install" => stagePreInstall()
        case "pre-build" => stagePreBuild()
        case "post-build" => stagePostBuild()
        // case "pre-clean" => stagePreClean()
        // case "post-clean" => stagePostClean()
        case _ => 0
    }
}
