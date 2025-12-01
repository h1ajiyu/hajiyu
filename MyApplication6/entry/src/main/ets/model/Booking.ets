// src/main/ets/model/Booking.ts
export class Booking {
  id: string
  classroomId: string
  teacher: string
  className: string
  course: string
  startTime: Date
  endTime: Date
  purpose: string
  status: 'active' | 'completed' | 'cancelled'

  constructor(
    id: string,
    classroomId: string,
    teacher: string,
    className: string,
    course: string,
    startTime: Date,
    endTime: Date,
    purpose: string
  ) {
    this.id = id
    this.classroomId = classroomId
    this.teacher = teacher
    this.className = className
    this.course = course
    this.startTime = startTime
    this.endTime = endTime
    this.purpose = purpose
    this.status = 'active'
  }
}

// ➜ 新增：用于更新的显式结构（已导出）
export interface BookingUpdate {
  teacher: string
  className: string
  course: string
  purpose: string
  startTime: Date
  endTime: Date
}
