/*this is ts file for computer.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0*/
import {Computer} from './computer_pb'
import {CPU} from './computer_pb'
export const cjLib: CustomLib = requireCJLib('libp0.so') as CustomLib
export function unpackComputer(bytes: ArrayBuffer): Computer{
    return JSON.parse(cjLib.unpackComputer(bytes)) as Computer
}
export function packComputer(jsobj: Computer): ArrayBuffer {
    return cjLib.packComputer(JSON.stringify(jsobj))
}
export function unpackCPU(bytes: ArrayBuffer): CPU{
    return JSON.parse(cjLib.unpackCPU(bytes)) as CPU
}
export function packCPU(jsobj: CPU): ArrayBuffer {
    return cjLib.packCPU(JSON.stringify(jsobj))
}
