/*this is ts file for example0000.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0.big*/
import {Person0000} from './example0000_pb'
import {Phone0000} from './example0000_pb'
import {SocialAccount0000} from './example0000_pb'
import {Example0000} from './example0000_pb'
import {A0000} from './example0000_pb'
const cjLib: CustomLib = requireCJLib('libp0_big.so') as CustomLib
export function unpackPerson0000(bytes: ArrayBuffer): Person0000{
    return JSON.parse(cjLib.unpackPerson0000(bytes),(key,value)=>{
        return value
    }) as Person0000
}
export function packPerson0000(jsobj: Person0000): ArrayBuffer {
    return cjLib.packPerson0000(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackPhone0000(bytes: ArrayBuffer): Phone0000{
    return JSON.parse(cjLib.unpackPhone0000(bytes),(key,value)=>{
        return value
    }) as Phone0000
}
export function packPhone0000(jsobj: Phone0000): ArrayBuffer {
    return cjLib.packPhone0000(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackSocialAccount0000(bytes: ArrayBuffer): SocialAccount0000{
    return JSON.parse(cjLib.unpackSocialAccount0000(bytes),(key,value)=>{
        return value
    }) as SocialAccount0000
}
export function packSocialAccount0000(jsobj: SocialAccount0000): ArrayBuffer {
    return cjLib.packSocialAccount0000(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackExample0000(bytes: ArrayBuffer): Example0000{
    return JSON.parse(cjLib.unpackExample0000(bytes)) as Example0000
}
export function packExample0000(jsobj: Example0000): ArrayBuffer {
    return cjLib.packExample0000(JSON.stringify(jsobj))
}
export function unpackA0000(bytes: ArrayBuffer): A0000{
    return JSON.parse(cjLib.unpackA0000(bytes),(key,value)=>{
        return value
    }) as A0000
}
export function packA0000(jsobj: A0000): ArrayBuffer {
    return cjLib.packA0000(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
