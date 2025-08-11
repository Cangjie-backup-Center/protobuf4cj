/*this is ts file for e1.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:default*/
import {Person1} from './e1_pb'
const cjLib: CustomLib = requireCJLib('libdefault.so') as CustomLib
export function unpackPerson1(bytes: ArrayBuffer): Person1{
    return JSON.parse(cjLib.unpackPerson1(bytes),(key,value)=>{
        return value
    }) as Person1
}
export function packPerson1(jsobj: Person1): ArrayBuffer {
    return cjLib.packPerson1(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
