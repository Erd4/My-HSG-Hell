import SwiftUI

struct DashboardView: View {
    @ObservedObject var store: DeliverableStore
    @ObservedObject var lectureStore: LectureStore
    @Binding var selectedTab: AppTab

    private var nextExam: Exam? {
        SemesterData.exams.filter { !$0.isPast }.sorted { $0.date < $1.date }.first
    }

    private var currentPhase: StudyPhase? {
        SemesterData.phases.first { $0.isCurrent }
    }

    /// Next deliverable(s) — groups all that share the same due date as the soonest one
    private var nextDeliverables: [Deliverable] {
        let upcoming = store.deliverables
            .filter { !$0.isCompleted && !$0.isPast }
            .sorted { $0.dueDate < $1.dueDate }
        guard let firstDate = upcoming.first?.dueDate else { return [] }
        let cal = Calendar.current
        return upcoming.filter { cal.isDate($0.dueDate, inSameDayAs: firstDate) }
    }

    private var completedECTS: Int {
        SemesterData.ectsCompletedBy(Date())
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // ── Hero: Days Until Next Exam ──
                if let exam = nextExam {
                    heroCard(exam)
                }

                // ── Deliverable Countdown (tap → Tasks) ──
                if !nextDeliverables.isEmpty {
                    Button {
                        withAnimation { selectedTab = .tasks }
                    } label: {
                        deliverableCountdown
                    }
                    .buttonStyle(.plain)
                }

                // ── Current Phase (tappable → Tasks tab) ──
                if let phase = currentPhase {
                    Button {
                        withAnimation { selectedTab = .tasks }
                    } label: {
                        phaseCard(phase)
                    }
                    .buttonStyle(.plain)
                }

                // ── Lecture Progress ──
                lectureProgressCard

                // ── ECTS Ring ──
                ectsCard

                // ── May 20 Warning ──
                tripleExamWarning
            }
            .padding()
        }
        .background(Color.clear)
    }

    // MARK: - Hero Card

    @ViewBuilder
    func heroCard(_ exam: Exam) -> some View {
        VStack(spacing: 8) {
            Text(exam.daysUntil <= 0 ? "TODAY" : "\(exam.daysUntil)")
                .font(.system(size: 72, weight: .black, design: .rounded))
                .foregroundStyle(exam.daysUntil <= 7 ? Color.red : exam.course.color)

            Text(exam.daysUntil <= 0 ? "EXAM DAY" : "days until next exam")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack(spacing: 6) {
                Circle().fill(exam.course.color).frame(width: 10, height: 10)
                Text(exam.course.name)
                    .font(.headline)
                Text("•")
                    .foregroundStyle(.secondary)
                Text(exam.dateString)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            HStack(spacing: 12) {
                Label(exam.format.rawValue, systemImage: exam.format.icon)
                    .font(.caption)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(exam.format == .openBook ?
                                Color.orange.opacity(0.15) : Color.blue.opacity(0.15))
                    .clipShape(Capsule())

                Text(exam.weight)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .padding(.horizontal)
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.08), radius: 12, y: 4)
        }
    }

    // MARK: - Deliverable Countdown

    var deliverableCountdown: some View {
        let first = nextDeliverables[0]
        let daysLeft = first.daysUntil

        return VStack(spacing: 10) {
            // Big countdown number
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(daysLeft <= 0 ? "TODAY" : "\(daysLeft)")
                    .font(.system(size: 48, weight: .black, design: .rounded))
                    .foregroundStyle(daysLeft <= 3 ? Color.red : daysLeft <= 7 ? Color.orange : Color.accentColor)
                if daysLeft > 0 {
                    Text(daysLeft == 1 ? "day" : "days")
                        .font(.title3.weight(.medium))
                        .foregroundStyle(.secondary)
                }
            }

            Text(daysLeft <= 0 ? "DELIVERABLE DUE" : "until next deliverable")
                .font(.caption)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)

            // List each deliverable due on that date
            VStack(spacing: 8) {
                ForEach(nextDeliverables) { d in
                    let course = SemesterData.allCourses.first { $0.id == d.courseId }
                    HStack(spacing: 10) {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(course?.color ?? .gray)
                            .frame(width: 4, height: 36)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(d.title)
                                .font(.subheadline.weight(.semibold))
                            HStack(spacing: 6) {
                                Text(course?.shortName ?? "")
                                    .font(.caption2.bold())
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background((course?.color ?? .gray).opacity(0.15))
                                    .clipShape(Capsule())
                                if d.isGroupWork {
                                    Label("Group", systemImage: "person.2.fill")
                                        .font(.caption2)
                                        .foregroundStyle(.secondary)
                                }
                                Text(d.weight)
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }
                        }

                        Spacer()

                        Text(d.dateString)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        }
    }

    // MARK: - Phase Card

    @ViewBuilder
    func phaseCard(_ phase: StudyPhase) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: "flame.fill")
                    .foregroundStyle(phase.color)
                Text("Current Phase")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .textCase(.uppercase)
                Spacer()
                HStack(spacing: 4) {
                    Text(phase.dateRange)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            Text(phase.name)
                .font(.title3.bold())

            Text(phase.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.gray.opacity(0.15))
                        .frame(height: 8)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(phase.color)
                        .frame(width: geo.size.width * phase.progress, height: 8)
                }
            }
            .frame(height: 8)

            Text("\(Int(phase.progress * 100))% complete")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        }
    }

    // MARK: - ECTS Card

    var ectsCard: some View {
        HStack(spacing: 20) {
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.15), lineWidth: 10)
                    .frame(width: 80, height: 80)
                Circle()
                    .trim(from: 0, to: Double(completedECTS) / Double(SemesterData.totalRequired))
                    .stroke(
                        AngularGradient(colors: [.green, .blue, .green], center: .center),
                        style: StrokeStyle(lineWidth: 10, lineCap: .round)
                    )
                    .frame(width: 80, height: 80)
                    .rotationEffect(.degrees(-90))
                VStack(spacing: 0) {
                    Text("\(completedECTS)")
                        .font(.title2.bold())
                    Text("/\(SemesterData.totalRequired)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("ECTS Progress")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .textCase(.uppercase)
                Text("\(SemesterData.totalRequired - completedECTS) ECTS remaining")
                    .font(.headline)
                Text("Need 25 to stay on track")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        }
    }

    // MARK: - Triple Exam Warning

    var tripleExamWarning: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundStyle(.red)
                Text("MAY 20 — TRIPLE EXAM DAY")
                    .font(.caption.bold())
                    .foregroundStyle(.red)
                Spacer()
            }
            VStack(alignment: .leading, spacing: 4) {
                examTimeLine("12:15–14:00", "Asset Pricing", SemesterData.ap.color, "CLOSED")
                examTimeLine("14:15–16:00", "Life Insurance", SemesterData.li.color, "CLOSED")
                examTimeLine("16:15–17:15", "Real Estate Finance", SemesterData.ref.color, "CLOSED")
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.red.opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.red.opacity(0.2), lineWidth: 1)
                )
        }
    }

    @ViewBuilder
    func examTimeLine(_ time: String, _ name: String, _ color: Color, _ format: String) -> some View {
        HStack(spacing: 8) {
            Text(time)
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
                .frame(width: 90, alignment: .leading)
            Circle().fill(color).frame(width: 8, height: 8)
            Text(name)
                .font(.caption.weight(.medium))
            Spacer()
            Text(format)
                .font(.caption2.bold())
                .foregroundStyle(.blue)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(Color.blue.opacity(0.1))
                .clipShape(Capsule())
        }
    }

    // MARK: - Lecture Progress Card

    var lectureProgressCard: some View {
        let courses: [Course] = [SemesterData.ap, SemesterData.li, SemesterData.ref,
                                  SemesterData.acv, SemesterData.bf, SemesterData.vcl]
        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "book.fill")
                    .foregroundStyle(.purple)
                Text("LECTURE PROGRESS")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
                Spacer()
                let done = lectureStore.lectures.filter(\.isCompleted).count
                let total = lectureStore.lectures.count
                Text("\(done)/\(total)")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            }

            ForEach(courses) { course in
                let progress = lectureStore.progress(for: course.id)
                let done = lectureStore.completedCount(for: course.id)
                let total = lectureStore.totalCount(for: course.id)

                HStack(spacing: 8) {
                    Text(course.shortName)
                        .font(.caption2.bold())
                        .frame(width: 30, alignment: .leading)
                        .foregroundStyle(course.color)

                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color.gray.opacity(0.12))
                                .frame(height: 6)
                            RoundedRectangle(cornerRadius: 3)
                                .fill(course.color)
                                .frame(width: geo.size.width * progress, height: 6)
                                .animation(.spring(response: 0.5), value: progress)
                        }
                    }
                    .frame(height: 6)

                    Text("\(done)/\(total)")
                        .font(.system(size: 10, weight: .medium, design: .monospaced))
                        .foregroundStyle(.secondary)
                        .frame(width: 35, alignment: .trailing)
                }
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        }
    }
}
