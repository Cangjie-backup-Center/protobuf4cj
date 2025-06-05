export declare class HelloRequest {
    name: string
    pack(): Array<number>
}

export declare interface CustomLib {
    HelloRequest: {new (bytes: Array<number>): HelloRequest}
}