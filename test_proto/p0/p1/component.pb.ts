/*this is ts file for component.proto*/
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib } from 'libark_interop_api.so'/*package:p0.p1*/
import {CPU} from './component_pb'
export const cjLib: CustomLib = requireCJLib('libp0_p1.so') as CustomLib
export function unpackCPU(bytes: ArrayBuffer): CPU{
    return JSON.parse(cjLib.unpackCPU(bytes)) as CPU
}
export function packCPU(jsobj: CPU): ArrayBuffer {
    return cjLib.packCPU(JSON.stringify(jsobj))
}
