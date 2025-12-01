// src/main/ets/pages/SelectTime.ets
import { Colors } from '../common/Constants'
import router from '@ohos.router'
import prompt from '@ohos.prompt'

@Entry
@Component
struct SelectTime {
  private classroomId: string = ''

  @State selectedDate: Date = new Date()
  @State startTime: string = '08:00'
  @State endTime: string = '10:00'

  readonly dateRange: string[] = this.generateDates()
  readonly timeRange: string[] = this.generateTimeSlots()

  aboutToAppear(): void {
    const params: Record<string, Object> = router.getParams() as Record<string, Object>
    this.classroomId = (params['classroomId'] as string) || ''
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

  confirm(): void {
    if (!this.validateTimeOrder()) return

    const startDate: Date = this.parseTimeString(this.startTime)
    const endDate: Date = this.parseTimeString(this.endTime)
    router.push({
      url: 'pages/AddBooking',
      params: {
        classroomId: this.classroomId,
        selectedDate: this.selectedDate.toISOString(),
        startTime: this.startTime,
        endTime: this.endTime
      }
    })
  }

  build() {
    Column() {
      Row() {
        Text('选择时间')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
      .padding(16)
      .backgroundColor(Colors.PRIMARY)

      Column() {
        Text('日期').fontSize(16).margin({ bottom: 8 })
        TextPicker({ range: this.dateRange, selected: 0 })
          .width('100%')
          .onChange((selectItem: string | string[], selectIndex: number | number[]) => {
            const idx = Array.isArray(selectIndex) ? selectIndex[0] : selectIndex
            const tmp: Date = new Date()
            tmp.setDate(tmp.getDate() + idx)
            this.selectedDate = tmp
          })

        Row() {
          Text('开始：').width('30%')
          TextPicker({ range: this.timeRange, selected: 0 })
            .width('70%')
            .onChange((selectItem: string | string[], selectIndex: number | number[]) => {
              const val = Array.isArray(selectItem) ? selectItem[0] : selectItem
              this.startTime = val
            })
        }
        .margin({ top: 12 })

        Row() {
          Text('结束：').width('30%')
          TextPicker({ range: this.timeRange, selected: 2 })
            .width('70%')
            .onChange((selectItem: string | string[], selectIndex: number | number[]) => {
              const val = Array.isArray(selectItem) ? selectItem[0] : selectItem
              this.endTime = val
            })
        }
        .margin({ top: 12 })
      }
      .padding(16)
      .backgroundColor(Colors.BG_GRAY)

      Button('下一步 →')
        .width('90%')
        .margin({ top: 24 })
        .backgroundColor(Colors.SUCCESS)
        .onClick(() => this.confirm())
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}