import { requireCJLib } from "libark_interop_loader.so";
import { NodeProxy, LeafProxy, CustomLib } from "libark_interop_api.so"
import { register_hsp_api } from 'cjhyapiregister';
import { hilog } from "@kit.PerformanceAnalysisKit";

// register_hsp_api()

interface CJLib {
  testCJ(src: string): string
}

const cjlib = requireCJLib("libohos_app_cangjie_msg.so") as CustomLib

@Component
export struct MainPage {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Button('msg').onClick(() => {
        let leaf: LeafProxy = new cjlib.LeafProxy(new ArrayBuffer(0))
        let node: NodeProxy = new cjlib.NodeProxy(new ArrayBuffer(0))
        leaf.value1 = 1
        leaf.value2 = 2
        leaf.value3 = true
        leaf.value4 = 'str4'
        leaf.addValue5(5)
        leaf.addValue6(6)
        leaf.addValue7(true)
        leaf.addValue8('str8')
        node.leaf = leaf
        node.addChildren(new cjlib.NodeProxy(new ArrayBuffer(0)))
        let bytes = node.pack()
        hilog.error(404, '', new Uint8Array(bytes).toString())
        hilog.error(404, '', new Uint8Array(bytes).toString())
      })
      Text(this.message)
        .fontSize(50)
        .fontWeight(FontWeight.Bold)
        .onClick(() => {
          const lib = requireCJLib("libohos_app_cangjie_msg.so") as CJLib
          this.message = lib.testCJ("Cangjie")
        })
    }
    .width('100%')
  }
}
