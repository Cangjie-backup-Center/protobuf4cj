// 导入仓颉运行时启动器和加载器，该名称为默认，不可以更改
import { requireCJLib } from "library"
// 导入在ArkTS侧对于仓颉接口的映射，该名称可在ark_interop_api下的oh_package.json5中更改
import { CustomLib, HelloRequest } from "library"
import { hilog } from "@kit.PerformanceAnalysisKit";
import { systemDateTime } from "@kit.BasicServicesKit";

// 加载自定义的仓颉互操作模块，该动态库名称为仓颉包名的名称，该名称可在仓颉包名编译时的toml文件中修改
const cjLib: CustomLib = requireCJLib("libohos_app_cangjie_library.so") as CustomLib

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
        .onClick(() => {
          this.message = 'Welcome';
          setTimeout(() => {
            pack(10000)
            unpack(10000)
          })
        })
    }
    .height('100%')
    .width('100%')
  }
}

let obj: HelloRequest = (() => {
  let h = new cjLib.HelloRequest(new ArrayBuffer(0))
  h.name = '测试'
  return h
})()
let bytes = new Uint8Array(new Uint8Array(obj.pack()))

function pack(n: number) {
  let t0 = systemDateTime.getTime(true)
  for (let i = 0; i < n; i++) {
    let bytes = obj.pack()
  }
  let time = systemDateTime.getTime(true) - t0
  hilog.error(0, 'bench', `pack ${n}, ${time} ns, ${time / n} ns/op`)
}

function unpack(n: number) {
  let t0 = systemDateTime.getTime(true)
  for (let i = 0; i < n; i++) {
    let obj1 = new cjLib.HelloRequest(bytes as ArrayBuffer)
    // if (obj1.name!=obj.name) {
    //   throw new Error(`${i} ${obj1.name}`)
    // }
  }
  let time = systemDateTime.getTime(true) - t0
  hilog.error(0, 'bench', `unpack ${n}, ${time} ns, ${time / n} ns/op`)
}