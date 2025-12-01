// src/main/ets/pages/ClassroomDetail.ets
import { Colors } from '../common/Constants'
import { Classroom } from '../model/Classroom'
import { Booking } from '../model/Booking'
import DataModel from '../model/DataModel'
import router from '@ohos.router'

@Entry
@Component
struct ClassroomDetail {
  private classroomId: string = ''
  @State classroom: Classroom | null = null
  @State bookings: Booking[] = []

  // 返回即刷新
  onPageShow(): void {
    this.bookings = DataModel.getBookingsByClassroomId(this.classroomId)
  }

  aboutToAppear(): void {
    const params: Record<string, Object> = router.getParams() as Record<string, Object>
    this.classroomId = (params['classroomId'] as string) || ''
    this.classroom = DataModel.getClassroomById(this.classroomId) ?? null
    this.bookings = DataModel.getBookingsByClassroomId(this.classroomId)
  }

  build() {
    Column() {
      if (this.classroom) {
        Column() {
          Text(`${this.classroom.building} ${this.classroom.name}`)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)

          Row() {
            Text(`容量：${this.classroom.capacity}人`)
              .fontSize(14)
            if (this.classroom.hasProjector) {
              Text('  |  有投影仪').fontSize(14).fontColor(Colors.SECONDARY)
            }
            if (this.classroom.hasComputer) {
              Text('  |  有电脑').fontSize(14).fontColor(Colors.SECONDARY)
            }
          }
          .margin({ top: 8 })
        }
        .width('100%')
        .padding(16)
        .backgroundColor(Colors.BG_GRAY)
      }

      Text('预约记录')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .padding(16)

      List() {
        ForEach(this.bookings, (booking: Booking) => {
          ListItem() {
            Column() {
              Row() {
                Text(`${booking.teacher}`).fontWeight(FontWeight.Bold)
                Text(`  |  ${booking.className}`).fontColor(Colors.TEXT_GRAY)
              }
              Text(`${booking.course}`)
                .fontSize(14)
                .margin({ top: 4, bottom: 4 })
              Text(
                `${booking.startTime.toLocaleString()} - ${booking.endTime.toLocaleString()}`
              )
                .fontSize(12)
                .fontColor(Colors.TEXT_LIGHT)
              Text(`用途：${booking.purpose}`)
                .fontSize(12)
                .fontColor(Colors.SECONDARY)
            }
            .width('100%')
            .padding(12)
            .backgroundColor(Colors.BG_GRAY)
            .borderRadius(8)
            .onClick(() => {
              router.push({
                url: 'pages/EditBooking',
                params: { bookingId: booking.id }
              })
            })
          }
          .padding({ left: 16, right: 16, top: 4, bottom: 4 })
        }, (b: Booking) => b.id)
      }
      .width('100%')
      .height('100%')

      if (this.bookings.length > 0) {
        Row() {
          Button('删除预约')
            .layoutWeight(1)
            .backgroundColor(Colors.ERROR)
            .onClick(() => {
              DataModel.deleteBooking(this.bookings[0].id)
              router.back()
            })
        }
        .padding(16)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Colors.BG_GRAY)
  }
}