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
    LeafProxy: {new (src: ArrayBuffer): LeafProxy}
    NodeProxy: {new (src: ArrayBuffer): NodeProxy}
}