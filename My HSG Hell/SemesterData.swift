import SwiftUI

// MARK: - All Course Data

struct SemesterData {

    // ───── Courses ─────

    static let ap = Course(id: "ap", name: "Asset Pricing", shortName: "AP", ects: 4,
                           color: Color(red: 0.35, green: 0.55, blue: 0.95), hexColor: "#5A8CF2", dropped: false)
    static let li = Course(id: "li", name: "Life Insurance", shortName: "LI", ects: 4,
                           color: Color(red: 0.95, green: 0.55, blue: 0.25), hexColor: "#F28C40", dropped: false)
    static let ref = Course(id: "ref", name: "Real Estate Finance", shortName: "REF", ects: 4,
                            color: Color(red: 0.25, green: 0.78, blue: 0.55), hexColor: "#40C78C", dropped: false)
    static let acv = Course(id: "acv", name: "Applied Corporate Valuation", shortName: "ACV", ects: 4,
                            color: Color(red: 0.85, green: 0.35, blue: 0.55), hexColor: "#D95A8C", dropped: false)
    static let bf = Course(id: "bf", name: "Behavioral Finance", shortName: "BF", ects: 4,
                           color: Color(red: 0.65, green: 0.45, blue: 0.85), hexColor: "#A673D9", dropped: false)
    static let vcl = Course(id: "vcl", name: "Venture Capital Lab", shortName: "VCL", ects: 4,
                            color: Color(red: 0.3, green: 0.75, blue: 0.85), hexColor: "#4DC0D9", dropped: false)
    static let rs = Course(id: "rs", name: "Research Seminar", shortName: "RS", ects: 3,
                           color: Color(red: 0.55, green: 0.55, blue: 0.55), hexColor: "#8C8C8C", dropped: false)
    static let fe = Course(id: "fe", name: "Financial Econometrics", shortName: "FE", ects: 4,
                           color: Color(red: 0.6, green: 0.6, blue: 0.6), hexColor: "#999999", dropped: true)

    static let activeCourses: [Course] = [ap, li, ref, acv, bf, vcl, rs]
    static let allCourses: [Course] = [ap, li, ref, acv, bf, vcl, rs, fe]

    // ───── Exams ─────

    static let exams: [Exam] = [
        Exam(id: "acv-exam", course: acv,
             date: makeDate(2026, 5, 19, 16, 15), endDate: makeDate(2026, 5, 19, 17, 45),
             weight: "50%", format: .openBook, notes: "Excel required. Build notes + templates beforehand."),

        Exam(id: "ap-exam", course: ap,
             date: makeDate(2026, 5, 20, 12, 15), endDate: makeDate(2026, 5, 20, 14, 0),
             weight: "60%", format: .closedBook, notes: "MCQ + problem sets. 40% from group assignment."),

        Exam(id: "li-exam", course: li,
             date: makeDate(2026, 5, 20, 14, 15), endDate: makeDate(2026, 5, 20, 16, 0),
             weight: "~100%", format: .closedBook, notes: "During last lecture slot."),

        Exam(id: "ref-exam", course: ref,
             date: makeDate(2026, 5, 20, 16, 15), endDate: makeDate(2026, 5, 20, 17, 15),
             weight: "70%", format: .closedBook, notes: "Decentral, 60 min. ~20% banked from R assignments."),

        Exam(id: "bf-exam", course: bf,
             date: makeDate(2026, 5, 8, 9, 0), endDate: makeDate(2026, 5, 8, 11, 0),
             weight: "Main", format: .written, notes: "Written exam."),

        Exam(id: "vcl-oral", course: vcl,
             date: makeDate(2026, 5, 11, 9, 0), endDate: makeDate(2026, 5, 11, 17, 0),
             weight: "40%", format: .oral, notes: "Term sheet negotiation roleplay."),
    ]

    // ───── Deliverables ─────

    static let deliverables: [Deliverable] = [
        // Research Seminar
        Deliverable(id: "rs-paper", courseId: "rs", title: "Research Paper", dueDate: makeDate(2026, 4, 10),
                    isGroupWork: true, weight: "Major", isCompleted: false),
        Deliverable(id: "rs-pres", courseId: "rs", title: "Presentation", dueDate: makeDate(2026, 4, 17),
                    isGroupWork: true, weight: "Major", isCompleted: false),

        // Asset Pricing
        Deliverable(id: "ap-group", courseId: "ap", title: "Group Assignment", dueDate: makeDate(2026, 5, 13),
                    isGroupWork: true, weight: "40%", isCompleted: false),

        // Real Estate Finance
        Deliverable(id: "ref-r3", courseId: "ref", title: "R Assignment 3", dueDate: makeDate(2026, 5, 6),
                    isGroupWork: false, weight: "10%", isCompleted: false),

        // ACV
        Deliverable(id: "acv-quiz", courseId: "acv", title: "Bi-weekly Quizzes (ongoing)", dueDate: makeDate(2026, 5, 12),
                    isGroupWork: false, weight: "10%", isCompleted: false),
        Deliverable(id: "acv-case", courseId: "acv", title: "Group Case Study", dueDate: makeDate(2026, 5, 15),
                    isGroupWork: true, weight: "40%", isCompleted: false),

        // VCL
        Deliverable(id: "vcl-memo", courseId: "vcl", title: "Investment Memo + Term Sheet", dueDate: makeDate(2026, 5, 25, 23, 59),
                    isGroupWork: true, weight: "50%", isCompleted: false),

        // BF
        Deliverable(id: "bf-pres", courseId: "bf", title: "Group Presentation", dueDate: makeDate(2026, 4, 8),
                    isGroupWork: true, weight: "Part of grade", isCompleted: false),
    ]

    // ───── Lectures ─────

    // AP: 11 lectures, Wednesdays, Feb 18 – May 13 (Easter break Apr 8 + Apr 15 off)
    static let apLectures: [Lecture] = [
        Lecture(id: "ap-L01", courseId: "ap", number: 1, date: makeDate(2026, 2, 18, 10, 15), title: "Lecture 1", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L02", courseId: "ap", number: 2, date: makeDate(2026, 2, 25, 10, 15), title: "Lecture 2", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L03", courseId: "ap", number: 3, date: makeDate(2026, 3, 4, 10, 15), title: "Lecture 3", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L04", courseId: "ap", number: 4, date: makeDate(2026, 3, 11, 10, 15), title: "Lecture 4", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L05", courseId: "ap", number: 5, date: makeDate(2026, 3, 18, 10, 15), title: "Lecture 5", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L06", courseId: "ap", number: 6, date: makeDate(2026, 3, 25, 10, 15), title: "Lecture 6", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L07", courseId: "ap", number: 7, date: makeDate(2026, 4, 1, 10, 15), title: "Lecture 7", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L08", courseId: "ap", number: 8, date: makeDate(2026, 4, 22, 10, 15), title: "Lecture 8", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L09", courseId: "ap", number: 9, date: makeDate(2026, 4, 29, 10, 15), title: "Lecture 9", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L10", courseId: "ap", number: 10, date: makeDate(2026, 5, 6, 10, 15), title: "Lecture 10", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ap-L11", courseId: "ap", number: 11, date: makeDate(2026, 5, 13, 10, 15), title: "Lecture 11", isDoubleSession: false, isCompleted: false),
    ]

    // LI: 12 lectures, Wednesdays, Feb 18 – May 20 (Easter break Apr 8 + Apr 15 off)
    static let liLectures: [Lecture] = [
        Lecture(id: "li-L01", courseId: "li", number: 1, date: makeDate(2026, 2, 18, 14, 15), title: "Lecture 1", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L02", courseId: "li", number: 2, date: makeDate(2026, 2, 25, 14, 15), title: "Lecture 2", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L03", courseId: "li", number: 3, date: makeDate(2026, 3, 4, 14, 15), title: "Lecture 3", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L04", courseId: "li", number: 4, date: makeDate(2026, 3, 11, 14, 15), title: "Lecture 4", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L05", courseId: "li", number: 5, date: makeDate(2026, 3, 18, 14, 15), title: "Lecture 5", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L06", courseId: "li", number: 6, date: makeDate(2026, 3, 25, 14, 15), title: "Lecture 6", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L07", courseId: "li", number: 7, date: makeDate(2026, 4, 1, 14, 15), title: "Lecture 7", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L08", courseId: "li", number: 8, date: makeDate(2026, 4, 22, 14, 15), title: "Lecture 8", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L09", courseId: "li", number: 9, date: makeDate(2026, 4, 29, 14, 15), title: "Lecture 9", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L10", courseId: "li", number: 10, date: makeDate(2026, 5, 6, 14, 15), title: "Lecture 10", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L11", courseId: "li", number: 11, date: makeDate(2026, 5, 13, 14, 15), title: "Lecture 11", isDoubleSession: false, isCompleted: false),
        Lecture(id: "li-L12", courseId: "li", number: 12, date: makeDate(2026, 5, 20, 14, 15), title: "Lecture 12 (+ Exam)", isDoubleSession: false, isCompleted: false),
    ]

    // REF: ~11 lectures, mostly Wed + a few Mon/Tue double sessions
    static let refLectures: [Lecture] = [
        Lecture(id: "ref-L01", courseId: "ref", number: 1, date: makeDate(2026, 2, 18, 16, 15), title: "Lecture 1", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L02", courseId: "ref", number: 2, date: makeDate(2026, 2, 25, 16, 15), title: "Lecture 2", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L03", courseId: "ref", number: 3, date: makeDate(2026, 3, 4, 16, 15), title: "Lecture 3", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L03b", courseId: "ref", number: 4, date: makeDate(2026, 3, 9, 10, 15), title: "Double Session (Mon)", isDoubleSession: true, isCompleted: false),
        Lecture(id: "ref-L04", courseId: "ref", number: 5, date: makeDate(2026, 3, 11, 16, 15), title: "Lecture 5", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L05", courseId: "ref", number: 6, date: makeDate(2026, 3, 18, 16, 15), title: "Lecture 6", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L06", courseId: "ref", number: 7, date: makeDate(2026, 3, 25, 16, 15), title: "Lecture 7", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L07", courseId: "ref", number: 8, date: makeDate(2026, 4, 1, 16, 15), title: "Lecture 8", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L08", courseId: "ref", number: 9, date: makeDate(2026, 4, 22, 16, 15), title: "Lecture 9", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L09", courseId: "ref", number: 10, date: makeDate(2026, 4, 29, 16, 15), title: "Lecture 10", isDoubleSession: false, isCompleted: false),
        Lecture(id: "ref-L10", courseId: "ref", number: 11, date: makeDate(2026, 5, 6, 16, 15), title: "Lecture 11", isDoubleSession: false, isCompleted: false),
    ]

    // ACV: 11 sessions, Mon+Tue block, Apr 13 – May 18
    static let acvLectures: [Lecture] = [
        Lecture(id: "acv-L01", courseId: "acv", number: 1, date: makeDate(2026, 4, 13, 8, 15), title: "Session 1 (Mon)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L02", courseId: "acv", number: 2, date: makeDate(2026, 4, 14, 8, 15), title: "Session 2 (Tue)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L03", courseId: "acv", number: 3, date: makeDate(2026, 4, 20, 8, 15), title: "Session 3 (Mon)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L04", courseId: "acv", number: 4, date: makeDate(2026, 4, 21, 8, 15), title: "Session 4 (Tue)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L05", courseId: "acv", number: 5, date: makeDate(2026, 4, 27, 8, 15), title: "Session 5 (Mon)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L06", courseId: "acv", number: 6, date: makeDate(2026, 4, 28, 8, 15), title: "Session 6 (Tue)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L07", courseId: "acv", number: 7, date: makeDate(2026, 5, 4, 8, 15), title: "Session 7 (Mon)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L08", courseId: "acv", number: 8, date: makeDate(2026, 5, 5, 8, 15), title: "Session 8 (Tue)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L09", courseId: "acv", number: 9, date: makeDate(2026, 5, 11, 8, 15), title: "Session 9 (Mon)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L10", courseId: "acv", number: 10, date: makeDate(2026, 5, 12, 8, 15), title: "Session 10 (Tue)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "acv-L11", courseId: "acv", number: 11, date: makeDate(2026, 5, 18, 8, 15), title: "Session 11 (Mon)", isDoubleSession: false, isCompleted: false),
    ]

    // BF: 6 teaching days — block course Mar 30–Apr 2 + presentations Apr 9–10
    static let bfLectures: [Lecture] = [
        Lecture(id: "bf-L01", courseId: "bf", number: 1, date: makeDate(2026, 3, 30, 9, 0), title: "Block Day 1 (Mon)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "bf-L02", courseId: "bf", number: 2, date: makeDate(2026, 3, 31, 9, 0), title: "Block Day 2 (Tue)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "bf-L03", courseId: "bf", number: 3, date: makeDate(2026, 4, 1, 9, 0), title: "Block Day 3 (Wed)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "bf-L04", courseId: "bf", number: 4, date: makeDate(2026, 4, 2, 9, 0), title: "Block Day 4 (Thu)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "bf-L05", courseId: "bf", number: 5, date: makeDate(2026, 4, 9, 9, 0), title: "Presentations Day 1", isDoubleSession: false, isCompleted: false),
        Lecture(id: "bf-L06", courseId: "bf", number: 6, date: makeDate(2026, 4, 10, 9, 0), title: "Presentations Day 2", isDoubleSession: false, isCompleted: false),
    ]

    // VCL: 4 lab days, Apr 7–10
    static let vclLectures: [Lecture] = [
        Lecture(id: "vcl-L01", courseId: "vcl", number: 1, date: makeDate(2026, 4, 7, 9, 0), title: "Lab Day 1 (Tue)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "vcl-L02", courseId: "vcl", number: 2, date: makeDate(2026, 4, 8, 9, 0), title: "Lab Day 2 (Wed)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "vcl-L03", courseId: "vcl", number: 3, date: makeDate(2026, 4, 9, 9, 0), title: "Lab Day 3 (Thu)", isDoubleSession: false, isCompleted: false),
        Lecture(id: "vcl-L04", courseId: "vcl", number: 4, date: makeDate(2026, 4, 10, 9, 0), title: "Lab Day 4 (Fri)", isDoubleSession: false, isCompleted: false),
    ]

    // All lectures flat
    static let allLectures: [Lecture] = apLectures + liLectures + refLectures + acvLectures + bfLectures + vclLectures

    // Lectures grouped by course
    static func lectures(for courseId: String) -> [Lecture] {
        allLectures.filter { $0.courseId == courseId }.sorted { $0.date < $1.date }
    }

    // ───── Study Phases ─────

    static let phases: [StudyPhase] = [
        StudyPhase(id: "p1", name: "Group Work Crunch",
                   startDate: makeDate(2026, 4, 1), endDate: makeDate(2026, 4, 18),
                   description: "RS paper + presentation, BF prep, ongoing lectures",
                   color: Color(red: 0.95, green: 0.75, blue: 0.3)),
        StudyPhase(id: "p2", name: "Deep Catch-Up",
                   startDate: makeDate(2026, 4, 19), endDate: makeDate(2026, 5, 4),
                   description: "6 weeks of AP, LI, REF slides to cover",
                   color: Color(red: 0.95, green: 0.55, blue: 0.3)),
        StudyPhase(id: "p3", name: "Exam Sprint",
                   startDate: makeDate(2026, 5, 5), endDate: makeDate(2026, 5, 20),
                   description: "Final prep → ACV May 19, Triple Exam May 20",
                   color: Color(red: 0.9, green: 0.3, blue: 0.35)),
        StudyPhase(id: "p4", name: "VCL Final",
                   startDate: makeDate(2026, 5, 21), endDate: makeDate(2026, 5, 25),
                   description: "Investment Memo + Term Sheet submission",
                   color: Color(red: 0.3, green: 0.75, blue: 0.85)),
    ]

    // ───── ECTS Tracking ─────

    static let totalRequired: Int = 25
    static let rsECTS: Int = 3 // done by Apr 18
    static let courseECTS: Int = 4 // per course

    static func ectsCompletedBy(_ date: Date) -> Int {
        var total = 0
        // RS done after Apr 18
        if date >= makeDate(2026, 4, 18) { total += 3 }
        // Each exam adds 4 ECTS when passed
        for exam in exams {
            if date >= exam.date { total += exam.course.ects }
        }
        return total
    }
}
