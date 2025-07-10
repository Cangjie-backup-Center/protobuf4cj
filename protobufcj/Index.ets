import { requireCJLib } from "libark_interop_loader.so";
import { NodeProxy, LeafProxy, CustomLib } from "./ark_interop_api"

const cjlib = requireCJLib("libohos_app_cangjie_msg.so") as CustomLib

export { NodeProxy as Node, LeafProxy as Leaf }

export function newNode(src?: ArrayBuffer): NodeProxy {
  let node = new cjlib.NodeProxy(src ?? new ArrayBuffer(0))
  node['children'] = (v: NodeProxy) => node.addChildren(v)
  node['encode'] = () => new Uint8Array(node.pack())
  return node
}

export function newLeaf(src?: ArrayBuffer): LeafProxy {
  let leaf = new cjlib.LeafProxy(src ?? new ArrayBuffer(0))
  leaf['value5'] = (v: number) => leaf.addValue5(v)
  leaf['value6'] = (v: number) => leaf.addValue6(v)
  leaf['value7'] = (v: boolean) => leaf.addValue7(v)
  leaf['value8'] = (v: string) => leaf.addValue8(v)
  return leaf
}

export { MainPage } from './src/main/ets/components/MainPage'

