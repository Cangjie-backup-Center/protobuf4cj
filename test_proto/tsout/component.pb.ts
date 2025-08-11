/*this is ts file for component.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0.p1*/
import {CPU} from './component_pb'
const cjLib: CustomLib = requireCJLib('libp0_p1.so') as CustomLib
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
