export { MainPage } from './src/main/ets/components/MainPage';

// 导入仓颉运行时启动器和加载器，该名称为默认，不可以更改
export { requireCJLib } from "libark_interop_loader.so"

// 导入在ArkTS侧对于仓颉接口的映射，该名称可在ark_interop_api下的oh_package.json5中更改
export { CustomLib, HelloRequest } from "libark_interop_api.so"