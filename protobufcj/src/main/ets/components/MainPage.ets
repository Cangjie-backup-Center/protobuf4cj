import { requireCJLib } from "libark_interop_loader.so";
import { NodeProxy, LeafProxy, newNode, newLeaf } from "../../../../ark_interop_api"
// import { register_hsp_api } from 'cjhyapiregister';
import { hilog } from "@kit.PerformanceAnalysisKit";

// register_hsp_api()

interface CJLib {
  testCJ(src: string): string
}

// const cjlib = requireCJLib("libohos_app_cangjie_msg.so") as CustomLib

@Component
export struct MainPage {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Button('msg').onClick(() => {
        let leaf: LeafProxy = newLeaf()
        let node: NodeProxy = newNode()
        leaf.value1 = 1
        leaf.value2 = 2
        leaf.value3 = true
        leaf.value4 = 'str4'
        leaf.addValue5(5)
        leaf.addValue6(6)
        leaf.addValue7(true)
        leaf.addValue8('str8')
        node.leaf = leaf
        node.addChildren(newNode())
        let bytes = node.pack()
        hilog.error(404, '', new Uint8Array(bytes).toString())
        let a = newNode(new Uint8Array(bytes))
        hilog.error(404, '', a.leaf.value4)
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
