// src/main/ets/pages/AddBooking.ets
import { Colors } from '../common/Constants'
import { Booking } from '../model/Booking'
import { Classroom } from '../model/Classroom'
import DataModel from '../model/DataModel'
import router from '@ohos.router'
import prompt from '@ohos.prompt'

@Entry
@Component
struct AddBooking {
  private classroomId: string = ''
  private selectedDate: Date = new Date()
  private startTime: string = '08:00'
  private endTime: string = '10:00'

  @State classroom: Classroom | null = null
  @State teacher: string = ''
  @State className: string = ''
  @State course: string = ''
  @State purpose: string = ''

  aboutToAppear(): void {
    const params: Record<string, Object> = router.getParams() as Record<string, Object>
    this.classroomId = (params['classroomId'] as string) || ''
    this.selectedDate = new Date(params['selectedDate'] as string)
    this.startTime = params['startTime'] as string
    this.endTime = params['endTime'] as string
    this.classroom = DataModel.getClassroomById(this.classroomId) ?? null
  }

  parseTimeString(timeStr: string): Date {
    const parts: string[] = timeStr.split(':')
    const h: number = Number(parts[0])
    const m: number = Number(parts[1])
    const d: Date = new Date(this.selectedDate)
    d.setHours(h, m, 0, 0)
    return d
  }

  submitBooking(): void {
    if (!this.teacher || !this.className || !this.course || !this.purpose) {
      prompt.showToast({ message: '请填写完整信息', duration: 2000 })
      return
    }
    const startDate: Date = this.parseTimeString(this.startTime)
    const endDate: Date = this.parseTimeString(this.endTime)

    if (!DataModel.isClassroomAvailable(this.classroomId, startDate, endDate)) {
      prompt.showToast({ message: '该时间段教室已被占用', duration: 2000 })
      return
    }

    const booking: Booking = new Booking(
      Date.now().toString(),
      this.classroomId,
      this.teacher,
      this.className,
      this.course,
      startDate,
      endDate,
      this.purpose
    )
    DataModel.addBooking(booking)
    router.push({ url: 'pages/Index' }) // 回到首页
  }

  build() {
    Column() {
      Row() {
        Text('预约教室')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
      .padding(24)
      .backgroundColor(Colors.PRIMARY)

      if (this.classroom) {
        Column() {
          Text(`${this.classroom.building} ${this.classroom.name}`)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
          Text(`${this.selectedDate.toLocaleDateString()}  ${this.startTime}–${this.endTime}`)
            .fontSize(14)
            .fontColor(Colors.TEXT_GRAY)
        }
        .width('100%')
        .padding(24)
        .backgroundColor('#E8F5E9')
      }

      Scroll() {
        Column() {
          Column() {
            Text('老师姓名').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextInput({ placeholder: '请输入老师姓名' })
              .width('100%')
              .onChange((v: string) => (this.teacher = v))
          }
          .padding(12)

          Column() {
            Text('班级').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextInput({ placeholder: '请输入班级名称' })
              .width('100%')
              .onChange((v: string) => (this.className = v))
          }
          .padding(12)

          Column() {
            Text('课程名称').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextInput({ placeholder: '请输入课程名称' })
              .width('100%')
              .onChange((v: string) => (this.course = v))
          }
          .padding(12)

          Column() {
            Text('用途').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextInput({ placeholder: '请输入用途' })
              .width('100%')
              .onChange((v: string) => (this.purpose = v))
          }
          .padding(12)

          Row() {
            Button('提交预约')
              .width('100%')
              .margin({ top: 24 })
              .backgroundColor(Colors.SUCCESS)
              .onClick(() => this.submitBooking())
          }
          .padding(12)
        }
        .padding(24)
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}