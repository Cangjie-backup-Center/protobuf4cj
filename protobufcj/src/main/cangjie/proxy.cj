/**
 * Created on 009 25/7/9
 */
package ohos_app_cangjie_msg

import ohos.ark_interop_macro.Interop
import ohos.hilog.Hilog

@Interop[ArkTS]
public class LeafProxy {
    var instance: Leaf

    public init(src: Option<Array<Byte>>) {
        instance = if (let Some(src) <- src) {
            Leaf.fromBytes(src)
        } else {
            Leaf.empty()
        }
    }
    init(src: Leaf) {
        instance = src
    }

    public mut prop value1: Float64 {
        get() {
            instance.value1
        }
        set(_x) {
            instance.value1 = _x
        }
    }
    public mut prop value2: Int32 {
        get() {
            instance.value2
        }
        set(_x) {
            instance.value2 = _x
        }
    }
    public mut prop value3: Bool {
        get() {
            instance.value3
        }
        set(_x) {
            instance.value3 = _x
        }
    }
    public mut prop value4: String {
        get() {
            instance.value4
        }
        set(_x) {
            instance.value4 = _x
        }
    }
    public func addValue5(v: Float64): Unit {
        instance.value5.append(v)
    }
    public func addValue6(v: Int32): Unit {
        instance.value6.append(v)
    }
    public func addValue7(v: Bool): Unit {
        instance.value7.append(v)
    }
    public func addValue8(v: String): Unit {
        instance.value8.append(v)
    }
}

@Interop[ArkTS]
public class NodeProxy {
    var instance: Node
    public init(src: Option<Array<Byte>>) {
        instance = if (let Some(src) <- src) {
            Node.fromBytes(src)
        } else {
            Node.empty()
        }
    }
    public mut prop leaf: LeafProxy {
        get() {
            LeafProxy(instance.leaf)
        }
        set(_v) {
            instance.leaf = _v.instance
        }
    }
    public func addChildren(node: NodeProxy): Unit {
        instance.children.append(node.instance)
    }
    public func pack(): Array<Byte> {
        //        Hilog.error(404, '', instance.leaf.value8.toString())
        return instance.pack()
    }
}
