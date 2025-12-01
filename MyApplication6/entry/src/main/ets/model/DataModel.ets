// src/main/ets/model/DataModel.ts
import { Booking, BookingUpdate } from './Booking'
import { Classroom } from './Classroom'

class DataModel {
  private classrooms: Classroom[] = [
    new Classroom('1', '101', '教学楼A', 50, true, true),
    new Classroom('2', '102', '教学楼A', 50, true, false),
    new Classroom('3', '201', '教学楼A', 80, true, true),
    new Classroom('4', '301', '教学楼A', 100, true, true),
    new Classroom('5', '401', '教学楼B', 200, true, true),
  ]

  private bookings: Booking[] = []

  getAllClassrooms(): Classroom[] {
    return this.classrooms
  }

  getAllBookings(): Booking[] {
    return this.bookings
  }

  getClassroomById(id: string): Classroom | undefined {
    return this.classrooms.find(c => c.id === id)
  }

  getBookingsByClassroomId(classroomId: string): Booking[] {
    return this.bookings.filter(b => b.classroomId === classroomId && b.status === 'active')
  }

  isClassroomAvailable(classroomId: string, startDate: Date, endDate: Date): boolean {
    const bookings = this.getBookingsByTimeRange(startDate, endDate)
    return !bookings.some(b => b.classroomId === classroomId)
  }

  getBookingsByTimeRange(startDate: Date, endDate: Date): Booking[] {
    return this.bookings.filter(b => {
      if (b.status !== 'active') return false
      return (b.startTime <= startDate && b.endTime > startDate) ||
        (b.startTime < endDate && b.endTime >= endDate) ||
        (b.startTime >= startDate && b.endTime <= endDate)
    })
  }

  addBooking(booking: Booking): void {
    this.bookings.push(booking)
  }

  // 显式赋值接口，无展开
  updateBooking(bookingId: string, upd: BookingUpdate): void {
    const idx = this.bookings.findIndex(b => b.id === bookingId)
    if (idx === -1) return

    const target = this.bookings[idx]
    target.teacher = upd.teacher
    target.className = upd.className
    target.course = upd.course
    target.purpose = upd.purpose
    target.startTime = upd.startTime
    target.endTime = upd.endTime
  }

  deleteBooking(bookingId: string): void {
    const b = this.bookings.find(b => b.id === bookingId)
    if (b) b.status = 'cancelled'
  }
}

export default new DataModel()