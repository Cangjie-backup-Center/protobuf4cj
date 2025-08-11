/*this is ts file for example.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0*/
import {Person} from './example_pb'
import {Phone} from './example_pb'
import {SocialAccount} from './example_pb'
import {Example} from './example_pb'
import {A} from './example_pb'
const cjLib: CustomLib = requireCJLib('libp0.so') as CustomLib
export function unpackPerson(bytes: ArrayBuffer): Person{
    return JSON.parse(cjLib.unpackPerson(bytes),(key,value)=>{
        return value
    }) as Person
}
export function packPerson(jsobj: Person): ArrayBuffer {
    return cjLib.packPerson(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackPhone(bytes: ArrayBuffer): Phone{
    return JSON.parse(cjLib.unpackPhone(bytes),(key,value)=>{
        return value
    }) as Phone
}
export function packPhone(jsobj: Phone): ArrayBuffer {
    return cjLib.packPhone(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackSocialAccount(bytes: ArrayBuffer): SocialAccount{
    return JSON.parse(cjLib.unpackSocialAccount(bytes),(key,value)=>{
        return value
    }) as SocialAccount
}
export function packSocialAccount(jsobj: SocialAccount): ArrayBuffer {
    return cjLib.packSocialAccount(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackExample(bytes: ArrayBuffer): Example{
    return JSON.parse(cjLib.unpackExample(bytes)) as Example
}
export function packExample(jsobj: Example): ArrayBuffer {
    return cjLib.packExample(JSON.stringify(jsobj))
}
export function unpackA(bytes: ArrayBuffer): A{
    return JSON.parse(cjLib.unpackA(bytes),(key,value)=>{
        return value
    }) as A
}
export function packA(jsobj: A): ArrayBuffer {
    return cjLib.packA(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
