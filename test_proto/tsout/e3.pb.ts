/*this is ts file for e3.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0*/
import {Example3_e31} from './e3_pb'
import {Example3} from './e3_pb'
import {t1} from './e3_pb'
import {t2} from './e3_pb'
import {t3} from './e3_pb'
import {t4} from './e3_pb'
import {t5} from './e3_pb'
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
        if(key=='field8'){return BigInt(value)}
        return value
    }) as Example3
}
export function packExample3(jsobj: Example3): ArrayBuffer {
    return cjLib.packExample3(JSON.stringify(jsobj,(key,value)=>{
        if(key=='field1'){return Array.from(value)}
        if(key=='field6'){return value.toString()}
        if(key=='field7'){return value.toString()}
        if(key=='field8'){return value.toString()}
        return value
    }))
}
export function unpackt1(bytes: ArrayBuffer): t1{
    return JSON.parse(cjLib.unpackt1(bytes),(key,value)=>{
        if(key=='type'){return BigInt(value)}
        return value
    }) as t1
}
export function packt1(jsobj: t1): ArrayBuffer {
    return cjLib.packt1(JSON.stringify(jsobj,(key,value)=>{
        if(key=='type'){return value.toString()}
        return value
    }))
}
export function unpackt2(bytes: ArrayBuffer): t2{
    return JSON.parse(cjLib.unpackt2(bytes),(key,value)=>{
        if(key=='type'){return BigInt(value)}
        return value
    }) as t2
}
export function packt2(jsobj: t2): ArrayBuffer {
    return cjLib.packt2(JSON.stringify(jsobj,(key,value)=>{
        if(key=='type'){return value.toString()}
        return value
    }))
}
export function unpackt3(bytes: ArrayBuffer): t3{
    return JSON.parse(cjLib.unpackt3(bytes),(key,value)=>{
        return value
    }) as t3
}
export function packt3(jsobj: t3): ArrayBuffer {
    return cjLib.packt3(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackt4(bytes: ArrayBuffer): t4{
    return JSON.parse(cjLib.unpackt4(bytes),(key,value)=>{
        return value
    }) as t4
}
export function packt4(jsobj: t4): ArrayBuffer {
    return cjLib.packt4(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackt5(bytes: ArrayBuffer): t5{
    return JSON.parse(cjLib.unpackt5(bytes),(key,value)=>{
        if(key=='field1'){return new Uint8Array(value)}
        return value
    }) as t5
}
export function packt5(jsobj: t5): ArrayBuffer {
    return cjLib.packt5(JSON.stringify(jsobj,(key,value)=>{
        if(key=='field1'){return Array.from(value)}
        return value
    }))
}
