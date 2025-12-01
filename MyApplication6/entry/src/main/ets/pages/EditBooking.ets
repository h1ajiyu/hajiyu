// src/main/ets/pages/EditBooking.ets
import { Colors } from '../common/Constants'
import { Booking, BookingUpdate } from '../model/Booking'
import { Classroom } from '../model/Classroom'
import DataModel from '../model/DataModel'
import router from '@ohos.router'
import prompt from '@ohos.prompt'

@Entry
@Component
struct EditBooking {
  private bookingId: string = ''
  @State classroom: Classroom | null = null
  @State teacher: string = ''
  @State className: string = ''
  @State course: string = ''
  @State purpose: string = ''
  @State selectedDate: Date = new Date()
  @State startTime: string = '08:00'
  @State endTime: string = '10:00'

  readonly timeRange: string[] = this.generateTimeSlots()
  readonly dateRange: string[] = this.generateDates()

  aboutToAppear(): void {
    const params: Record<string, Object> = router.getParams() as Record<string, Object>
    this.bookingId = (params['bookingId'] as string) || ''
    const b: Booking | undefined = DataModel.getAllBookings().find(b => b.id === this.bookingId)
    if (b) {
      this.classroom = DataModel.getClassroomById(b.classroomId) ?? null
      this.teacher = b.teacher
      this.className = b.className
      this.course = b.course
      this.purpose = b.purpose
      this.selectedDate = b.startTime
      this.startTime = `${b.startTime.getHours().toString().padStart(2, '0')}:00`
      this.endTime = `${b.endTime.getHours().toString().padStart(2, '0')}:00`
    }
  }

  generateTimeSlots(): string[] {
    const slots: string[] = []
    for (let h = 8; h <= 22; h++) {
      slots.push(`${h.toString().padStart(2, '0')}:00`)
    }
    return slots
  }

  generateDates(): string[] {
    const dates: string[] = []
    const today: Date = new Date()
    for (let i = 0; i < 30; i++) {
      const d: Date = new Date(today)
      d.setDate(today.getDate() + i)
      dates.push(d.toLocaleDateString())
    }
    return dates
  }

  parseTimeString(timeStr: string): Date {
    const parts: string[] = timeStr.split(':')
    const h: number = Number(parts[0])
    const m: number = Number(parts[1])
    const d: Date = new Date(this.selectedDate)
    d.setHours(h, m, 0, 0)
    return d
  }

  validateTimeOrder(): boolean {
    const start = this.parseTimeString(this.startTime)
    const end = this.parseTimeString(this.endTime)
    if (start >= end) {
      prompt.showToast({ message: '开始时间必须早于结束时间', duration: 2000 })
      return false
    }
    return true
  }

  // src/main/ets/pages/EditBooking.ets（仅改 saveChanges 函数）
  saveChanges(): void {
    if (!this.validateTimeOrder()) return

    const startDate: Date = this.parseTimeString(this.startTime)
    const endDate: Date = this.parseTimeString(this.endTime)

    // 排除自己这条 booking
    const others = DataModel.getBookingsByTimeRange(startDate, endDate)
      .filter(b => b.id !== this.bookingId)

    if (others.some(b => b.classroomId === this.classroom!.id)) {
      prompt.showToast({ message: '该时间段已被他人占用', duration: 2000 })
      return
    }

    const upd: BookingUpdate = {
      teacher: this.teacher,
      className: this.className,
      course: this.course,
      purpose: this.purpose,
      startTime: startDate,
      endTime: endDate
    }
    DataModel.updateBooking(this.bookingId, upd)

    // === 立即跳转，不带 back ===
    router.push({
      url: 'pages/ClassroomDetail',
      params: { classroomId: this.classroom!.id }
    })
  }

  deleteBooking(): void {
    DataModel.deleteBooking(this.bookingId)
    router.back() // 直接返回，详情页 onPageShow 会刷新
  }

  build() {
    Column() {
      Row() {
        Text('编辑预约')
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
          // 1. 日期选择
          Column() {
            Text('日期').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextPicker({ range: this.dateRange, selected: 0 })
              .width('100%')
              .onChange((selectItem: string | string[], selectIndex: number | number[]) => {
                const idx = Array.isArray(selectIndex) ? selectIndex[0] : selectIndex
                const tmp: Date = new Date()
                tmp.setDate(tmp.getDate() + idx)
                this.selectedDate = tmp
              })
          }
          .padding(12)

          // 2. 开始时间
          Column() {
            Text('开始时间').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextPicker({ range: this.timeRange, selected: 0 })
              .width('100%')
              .onChange((selectItem: string | string[], selectIndex: number | number[]) => {
                const val = Array.isArray(selectItem) ? selectItem[0] : selectItem
                this.startTime = val
              })
          }
          .padding(12)

          // 3. 结束时间
          Column() {
            Text('结束时间').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextPicker({ range: this.timeRange, selected: 2 })
              .width('100%')
              .onChange((selectItem: string | string[], selectIndex: number | number[]) => {
                const val = Array.isArray(selectItem) ? selectItem[0] : selectItem
                this.endTime = val
              })
          }
          .padding(12)

          // 4. 其他字段
          Column() {
            Text('老师姓名').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextInput({ text: this.teacher })
              .width('100%')
              .onChange((v: string) => (this.teacher = v))
          }
          .padding(12)

          Column() {
            Text('班级').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextInput({ text: this.className })
              .width('100%')
              .onChange((v: string) => (this.className = v))
          }
          .padding(12)

          Column() {
            Text('课程名称').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextInput({ text: this.course })
              .width('100%')
              .onChange((v: string) => (this.course = v))
          }
          .padding(12)

          Column() {
            Text('用途').fontSize(14).fontColor(Colors.TEXT_GRAY)
            TextInput({ text: this.purpose })
              .width('100%')
              .onChange((v: string) => (this.purpose = v))
          }
          .padding(12)

          // 5. 操作按钮
          Row() {
            Button('保存')
              .layoutWeight(1)
              .margin({ right: 12 })
              .backgroundColor(Colors.SUCCESS)
              .onClick(() => this.saveChanges())

            Button('删除')
              .layoutWeight(1)
              .backgroundColor(Colors.ERROR)
              .onClick(() => this.deleteBooking())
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