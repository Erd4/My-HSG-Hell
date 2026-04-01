import Foundation
import SwiftUI

// MARK: - Course

struct Course: Identifiable, Hashable {
    let id: String
    let name: String
    let shortName: String
    let ects: Int
    let color: Color
    let hexColor: String
    let dropped: Bool

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
    static func == (lhs: Course, rhs: Course) -> Bool { lhs.id == rhs.id }
}

// MARK: - Exam

struct Exam: Identifiable {
    let id: String
    let course: Course
    let date: Date
    let endDate: Date
    let weight: String
    let format: ExamFormat
    let notes: String

    var daysUntil: Int {
        Calendar.current.dateComponents([.day], from: Calendar.current.startOfDay(for: Date()),
                                        to: Calendar.current.startOfDay(for: date)).day ?? 0
    }

    var isPast: Bool { date < Date() }

    var timeString: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "HH:mm"
        return "\(fmt.string(from: date))–\(fmt.string(from: endDate))"
    }

    var dateString: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "EEE, MMM d"
        return fmt.string(from: date)
    }
}

enum ExamFormat: String {
    case closedBook = "CLOSED BOOK"
    case openBook = "OPEN BOOK"
    case oral = "ORAL"
    case written = "WRITTEN"

    var icon: String {
        switch self {
        case .closedBook: return "lock.fill"
        case .openBook: return "book.fill"
        case .oral: return "mic.fill"
        case .written: return "pencil.line"
        }
    }
}

// MARK: - Deliverable

struct Deliverable: Identifiable, Codable {
    let id: String
    let courseId: String
    let title: String
    let dueDate: Date
    let isGroupWork: Bool
    let weight: String
    var isCompleted: Bool

    var daysUntil: Int {
        Calendar.current.dateComponents([.day], from: Calendar.current.startOfDay(for: Date()),
                                        to: Calendar.current.startOfDay(for: dueDate)).day ?? 0
    }

    var isPast: Bool { dueDate < Date() }

    var dateString: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "EEE, MMM d"
        return fmt.string(from: dueDate)
    }
}

// MARK: - Study Phase

struct StudyPhase: Identifiable {
    let id: String
    let name: String
    let startDate: Date
    let endDate: Date
    let description: String
    let color: Color

    var isCurrent: Bool {
        let now = Date()
        return now >= startDate && now <= endDate
    }

    var progress: Double {
        let now = Date()
        guard now >= startDate else { return 0 }
        guard now <= endDate else { return 1 }
        let total = endDate.timeIntervalSince(startDate)
        let elapsed = now.timeIntervalSince(startDate)
        return elapsed / total
    }

    var dateRange: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "MMM d"
        return "\(fmt.string(from: startDate)) – \(fmt.string(from: endDate))"
    }
}

// MARK: - Lecture

struct Lecture: Identifiable, Codable {
    let id: String
    let courseId: String
    let number: Int          // Lecture 1, 2, 3…
    let date: Date
    let title: String        // e.g. "Lecture 3" or "Block Day 2"
    let isDoubleSession: Bool
    var isCompleted: Bool

    var daysUntil: Int {
        Calendar.current.dateComponents([.day], from: Calendar.current.startOfDay(for: Date()),
                                        to: Calendar.current.startOfDay(for: date)).day ?? 0
    }

    var isPast: Bool { date < Date() }

    var dateString: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "EEE, MMM d"
        return fmt.string(from: date)
    }

    var shortDateString: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "MMM d"
        return fmt.string(from: date)
    }
}

// MARK: - ECTS Week Snapshot

struct ECTSWeek: Identifiable {
    let id: String
    let weekLabel: String
    let weekStart: Date
    let ectsOpen: Int
    let ectsResolved: Int
}

// MARK: - Date Helper

func makeDate(_ year: Int, _ month: Int, _ day: Int, _ hour: Int = 0, _ minute: Int = 0) -> Date {
    var c = DateComponents()
    c.year = year; c.month = month; c.day = day; c.hour = hour; c.minute = minute
    c.timeZone = TimeZone(identifier: "Europe/Zurich")
    return Calendar.current.date(from: c) ?? Date()
}
