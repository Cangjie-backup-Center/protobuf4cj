import { requireCJLib } from "libark_interop_loader.so";

export declare class NodeProxy {
  leaf: LeafProxy

  children(node: NodeProxy): void

  addChildren(node: NodeProxy): void

  pack(): ArrayBuffer

  encode(): Uint8Array
}

export declare class LeafProxy {
  value1: number
  value2: number
  value3: boolean
  value4: string

  value5(v: number): void

  value6(v: number): void

  value7(v: boolean): void

  value8(v: string): void

  addValue5(v: number): void

  addValue6(v: number): void

  addValue7(v: boolean): void

  addValue8(v: string): void
}

export declare interface CustomLib {
  LeafProxy: { new(src: ArrayBuffer | undefined): LeafProxy }
  NodeProxy: { new(src: ArrayBuffer | undefined): NodeProxy }
}

const cjlib = requireCJLib("libohos_app_cangjie_msg.so") as CustomLib

export function newNode(src?: Uint8Array): NodeProxy {
  let node = new cjlib.NodeProxy(src?.buffer)
  node['children'] = (v: NodeProxy) => node.addChildren(v)
  node['encode'] = () => new Uint8Array(node.pack())
  return node
}

export function newLeaf(src?: ArrayBuffer): LeafProxy {
  let leaf = new cjlib.LeafProxy(src)
  leaf['value5'] = (v: number) => leaf.addValue5(v)
  leaf['value6'] = (v: number) => leaf.addValue6(v)
  leaf['value7'] = (v: boolean) => leaf.addValue7(v)
  leaf['value8'] = (v: string) => leaf.addValue8(v)
  return leaf
}