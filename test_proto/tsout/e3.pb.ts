/*this is ts file for e3.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0*/
import {Example3_e31} from './e3_pb'
import {Example3} from './e3_pb'
const cjLib: CustomLib = requireCJLib('libp0.so') as CustomLib
export function unpackExample3_e31(bytes: ArrayBuffer): Example3_e31{
    return JSON.parse(cjLib.unpackExample3_e31(bytes),(key,value)=>{
        return value
    }) as Example3_e31
}
export function packExample3_e31(jsobj: Example3_e31): ArrayBuffer {
    return cjLib.packExample3_e31(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackExample3(bytes: ArrayBuffer): Example3{
    return JSON.parse(cjLib.unpackExample3(bytes),(key,value)=>{
        if(key=='field1'){return new Uint8Array(value)}
        if(key=='field6'){return BigInt(value)}
        if(key=='field7'){return BigInt(value)}
        return value
    }) as Example3
}
export function packExample3(jsobj: Example3): ArrayBuffer {
    return cjLib.packExample3(JSON.stringify(jsobj,(key,value)=>{
        if(key=='field1'){return Array.from(value)}
        if(key=='field6'){return value.toString()}
        if(key=='field7'){return value.toString()}
        return value
    }))
}
