// src/main/ets/common/Constants.ets

// 颜色常量
export class Colors {
  static readonly PRIMARY: string = '#FF5722'        // 主色（标题栏）
  static readonly SECONDARY: string = '#2196F3'      // 辅助色（按钮）
  static readonly SUCCESS: string = '#4CAF50'        // 成功/预约
  static readonly ERROR: string = '#F44336'          // 错误/占用
  static readonly BG_GRAY: string = '#F5F5F5'        // 卡片背景
  static readonly TEXT_GRAY: string = '#666666'      // 副文本
  static readonly TEXT_LIGHT: string = '#999999'     // 时间戳
}

// 间距常量
export class Spacing {
  static readonly SMALL: number = 4
  static readonly MEDIUM: number = 8
  static readonly LARGE: number = 12
  static readonly XLARGE: number = 16
  static readonly XXLARGE: number = 24
}

// 默认时间段（08:00 – 22:00，每 1 小时一格）
export class TimeSlots {
  static readonly START_HOUR: number = 8
  static readonly END_HOUR: number = 22
  static readonly STEP_MINUTES: number = 60

  static generateRange(): string[] {
    const slots: string[] = []
    for (let h = TimeSlots.START_HOUR; h <= TimeSlots.END_HOUR; h++) {
      slots.push(`${h.toString().padStart(2, '0')}:00`)
    }
    return slots
  }
}

// 日期范围（今天起 30 天）
export class DateRange {
  static readonly DAYS: number = 30

  static generateDates(): string[] {
    const dates: string[] = []
    const today: Date = new Date()
    for (let i = 0; i < DateRange.DAYS; i++) {
      const d: Date = new Date(today)
      d.setDate(today.getDate() + i)
      dates.push(d.toLocaleDateString())
    }
    return dates
  }
}