/*this is ts file for e2.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0*/
import {Example2} from './e2_pb'
const cjLib: CustomLib = requireCJLib('libp0.so') as CustomLib
export function unpackExample2(bytes: ArrayBuffer): Example2{
    return JSON.parse(cjLib.unpackExample2(bytes),(key,value)=>{
        if(key=='field3'){return BigInt(value)}
        return value
    }) as Example2
}
export function packExample2(jsobj: Example2): ArrayBuffer {
    return cjLib.packExample2(JSON.stringify(jsobj,(key,value)=>{
        if(key=='field3'){return value.toString()}
        return value
    }))
}
