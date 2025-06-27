package protoc

import stdx.encoding.base64.*

// extend FileDescriptorProto {
//     prop shortName: String {
//         get() {
//             this.name.replace("/", "_").replace(".", "_")
//         }
//     }
// }

func fileMsgName(name: String): String {
    name.replace("/", "_").replace(".", "_")
}
