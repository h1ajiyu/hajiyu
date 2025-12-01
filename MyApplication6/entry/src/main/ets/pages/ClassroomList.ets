// src/main/ets/pages/ClassroomList.ets
import { Colors } from '../common/Constants'
import { Classroom } from '../model/Classroom'
import DataModel from '../model/DataModel'
import router from '@ohos.router'

@Entry
@Component
struct ClassroomList {
  @State classrooms: Classroom[] = []

  aboutToAppear(): void {
    this.classrooms = DataModel.getAllClassrooms()
  }

  build() {
    Column() {
      Row() {
        Text('所有教室')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
      .padding(16)
      .backgroundColor(Colors.PRIMARY)

      List() {
        ForEach(this.classrooms, (cls: Classroom) => {
          ListItem() {
            Row() {
              Column() {
                Text(`${cls.building} ${cls.name}`)
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
                Text(`容量：${cls.capacity}人`)
                  .fontSize(14)
                  .fontColor(Colors.TEXT_GRAY)
                Row() {
                  if (cls.hasProjector) {
                    Text('投影仪 ').fontSize(12).fontColor(Colors.SECONDARY)
                  }
                  if (cls.hasComputer) {
                    Text('电脑').fontSize(12).fontColor(Colors.SECONDARY)
                  }
                }
              }
              .layoutWeight(1)
              Button('查看')
                .backgroundColor(Colors.SECONDARY)
                .onClick(() => {
                  router.push({
                    url: 'pages/ClassroomDetail',
                    params: { classroomId: cls.id }
                  })
                })
            }
            .width('100%')
            .padding(12)
            .backgroundColor(Colors.BG_GRAY)
            .borderRadius(8)
          }
          .padding({ left: 16, right: 16, top: 4, bottom: 4 })
        }, (cls: Classroom) => cls.id)
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}