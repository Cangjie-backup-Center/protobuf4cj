/*this is ts file for computer.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0*/
import {Computer} from './computer_pb'
import {CPU} from './computer_pb'
const cjLib: CustomLib = requireCJLib('libp0.so') as CustomLib
export function unpackComputer(bytes: ArrayBuffer): Computer{
    return JSON.parse(cjLib.unpackComputer(bytes),(key,value)=>{
        return value
    }) as Computer
}
export function packComputer(jsobj: Computer): ArrayBuffer {
    return cjLib.packComputer(JSON.stringify(jsobj,(key,value)=>{
        return value
    }))
}
export function unpackCPU(bytes: ArrayBuffer): CPU{
    return JSON.parse(cjLib.unpackCPU(bytes),(key,value)=>{
        if(key=='frequency'){return BigInt(value)}
        return value
    }) as CPU
}
export function packCPU(jsobj: CPU): ArrayBuffer {
    return cjLib.packCPU(JSON.stringify(jsobj,(key,value)=>{
        if(key=='frequency'){return value.toString()}
        return value
    }))
}
