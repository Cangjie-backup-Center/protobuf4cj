export declare class HelloRequest {
    name: string
    pack(): ArrayBuffer
}

export declare interface CustomLib {
    HelloRequest: {new (bytes: ArrayBuffer): HelloRequest}
}