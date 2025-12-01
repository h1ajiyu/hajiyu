// src/main/ets/pages/Index.ets
import { Colors } from '../common/Constants'
import router from '@ohos.router'

@Entry
@Component
struct Index {
  build() {
    Column() {
      Row() {
        Text('教室预约系统')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
      .padding(16)
      .backgroundColor(Colors.PRIMARY)

      Row() {
        Button('预约教室')
          .layoutWeight(1)
          .margin({ right: 12 })
          .onClick(() => {
            router.push({ url: 'pages/SelectClassroom' })
          })

        Button('查看教室')
          .layoutWeight(1)
          .onClick(() => {
            router.push({ url: 'pages/ClassroomList' })
          })
      }
      .padding(16)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}