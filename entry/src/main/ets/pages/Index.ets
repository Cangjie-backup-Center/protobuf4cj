import { MainPage } from 'msg/src/main/ets/components/MainPage'

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    RelativeContainer() {
      MainPage()
    }
    .height('100%')
    .width('100%')
  }
}