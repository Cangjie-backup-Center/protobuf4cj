/**
 * Created on 005 25/6/5
 */
package ohos_app_cangjie_library

import ohos.ark_interop.*
import ohos.ark_interop_macro.*
import p0.HelloRequest as HelloRequest__

@Interop[ArkTS]
public class HelloRequest {
    @Interop[ArkTS, Invisible]
    private let instance: HelloRequest__

    public init(bytes: JSArrayEx<UInt8>) {
        instance = HelloRequest__.fromBytes(bytes.toArray())
    }

    public mut prop name: String {
        get() {
            instance.name
        }
        set(v) {
            instance.name = v
        }
    }

    public func pack(): JSArrayEx<UInt8> {
        JSArrayEx(instance.pack())
    }
}
