import Foundation
import UserNotifications

/// Schedules local notifications for deliverable deadlines and daily briefings.
/// Requests permission on first launch, then reschedules whenever the app becomes active.
class NotificationManager {
    static let shared = NotificationManager()

    private let center = UNUserNotificationCenter.current()

    // MARK: - Permission

    func requestPermission() {
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                DispatchQueue.main.async { self.scheduleAll() }
            }
        }
    }

    // MARK: - Schedule Everything

    func scheduleAll() {
        // Clear old notifications and reschedule
        center.removeAllPendingNotificationRequests()
        scheduleDailyBriefing()
        scheduleDeliverableReminders()
        scheduleExamReminders()
    }

    // MARK: - Daily Briefing (every morning at 9:00)

    private func scheduleDailyBriefing() {
        // Schedule for the next 30 days
        let cal = Calendar.current
        let now = Date()

        for dayOffset in 0..<30 {
            guard let date = cal.date(byAdding: .day, value: dayOffset, to: now) else { continue }

            let body = buildDailyBriefing(for: date)
            guard !body.isEmpty else { continue }

            var trigger = DateComponents()
            trigger.year = cal.component(.year, from: date)
            trigger.month = cal.component(.month, from: date)
            trigger.day = cal.component(.day, from: date)
            trigger.hour = 9
            trigger.minute = 0

            let content = UNMutableNotificationContent()
            content.title = "Today's Plan"
            content.body = body
            content.sound = .default

            let id = "daily-\(trigger.year!)-\(trigger.month!)-\(trigger.day!)"
            let request = UNNotificationRequest(
                identifier: id,
                content: content,
                trigger: UNCalendarNotificationTrigger(dateMatching: trigger, repeats: false)
            )
            center.add(request)
        }
    }

    private func buildDailyBriefing(for date: Date) -> String {
        let cal = Calendar.current
        var parts: [String] = []

        // Exams today
        let examsToday = SemesterData.exams.filter { cal.isDate($0.date, inSameDayAs: date) }
        for exam in examsToday {
            parts.append("EXAM: \(exam.course.shortName) \(exam.timeString) (\(exam.format.rawValue))")
        }

        // Deliverables due today
        let dueToday = SemesterData.deliverables.filter { cal.isDate($0.dueDate, inSameDayAs: date) }
        for d in dueToday {
            let course = SemesterData.allCourses.first { $0.id == d.courseId }
            parts.append("DUE: \(course?.shortName ?? "") — \(d.title)")
        }

        // Lectures today
        let lecturestoday = SemesterData.allLectures.filter { cal.isDate($0.date, inSameDayAs: date) }
        if !lecturestoday.isEmpty {
            let names = lecturestoday.compactMap { lecture in
                SemesterData.allCourses.first { $0.id == lecture.courseId }?.shortName
            }
            let unique = Array(Set(names)).sorted()
            parts.append("Lectures: \(unique.joined(separator: ", "))")
        }

        return parts.joined(separator: " | ")
    }

    // MARK: - Deliverable Reminders (7 days, 2 days, 1 day before)

    private func scheduleDeliverableReminders() {
        let cal = Calendar.current
        let now = Date()
        let remindDays = [7, 2, 1]

        for d in SemesterData.deliverables {
            let course = SemesterData.allCourses.first { $0.id == d.courseId }
            let courseName = course?.shortName ?? ""

            for daysBefore in remindDays {
                guard let reminderDate = cal.date(byAdding: .day, value: -daysBefore, to: d.dueDate),
                      reminderDate > now else { continue }

                var trigger = DateComponents()
                trigger.year = cal.component(.year, from: reminderDate)
                trigger.month = cal.component(.month, from: reminderDate)
                trigger.day = cal.component(.day, from: reminderDate)
                trigger.hour = 10
                trigger.minute = 0

                let content = UNMutableNotificationContent()

                if daysBefore == 1 {
                    content.title = "Due Tomorrow!"
                    content.body = "\(courseName): \(d.title) is due tomorrow."
                } else {
                    content.title = "Deadline in \(daysBefore) days"
                    content.body = "\(courseName): \(d.title) is due \(d.dateString)."
                }
                content.sound = .default

                let id = "deliv-\(d.id)-\(daysBefore)d"
                let request = UNNotificationRequest(
                    identifier: id,
                    content: content,
                    trigger: UNCalendarNotificationTrigger(dateMatching: trigger, repeats: false)
                )
                center.add(request)
            }
        }
    }

    // MARK: - Exam Reminders (7 days, 2 days, 1 day before)

    private func scheduleExamReminders() {
        let cal = Calendar.current
        let now = Date()
        let remindDays = [7, 2, 1]

        for exam in SemesterData.exams {
            for daysBefore in remindDays {
                guard let reminderDate = cal.date(byAdding: .day, value: -daysBefore, to: exam.date),
                      reminderDate > now else { continue }

                var trigger = DateComponents()
                trigger.year = cal.component(.year, from: reminderDate)
                trigger.month = cal.component(.month, from: reminderDate)
                trigger.day = cal.component(.day, from: reminderDate)
                trigger.hour = 9
                trigger.minute = 30

                let content = UNMutableNotificationContent()

                if daysBefore == 1 {
                    content.title = "EXAM TOMORROW"
                    content.body = "\(exam.course.name) — \(exam.timeString) (\(exam.format.rawValue))"
                } else {
                    content.title = "Exam in \(daysBefore) days"
                    content.body = "\(exam.course.name) on \(exam.dateString) — \(exam.format.rawValue)"
                }
                content.sound = .default

                let id = "exam-\(exam.id)-\(daysBefore)d"
                let request = UNNotificationRequest(
                    identifier: id,
                    content: content,
                    trigger: UNCalendarNotificationTrigger(dateMatching: trigger, repeats: false)
                )
                center.add(request)
            }
        }
    }
}
