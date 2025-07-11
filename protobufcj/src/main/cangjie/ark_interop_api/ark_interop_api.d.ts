export declare class NodeProxy {
    leaf: LeafProxy
    addChildren(node: NodeProxy): void
    pack(): ArrayBuffer
}

export declare class LeafProxy {
    value1: number
    value2: number
    value3: boolean
    value4: string
    addValue5(v: number): void
    addValue6(v: number): void
    addValue7(v: boolean): void
    addValue8(v: string): void
}

export declare interface CustomLib {
    LeafProxy: {new (src: ArrayBuffer | undefined): LeafProxy}
    NodeProxy: {new (src: ArrayBuffer | undefined): NodeProxy}
}