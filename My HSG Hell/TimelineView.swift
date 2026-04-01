import SwiftUI

struct TimelineView: View {
    @ObservedObject var store: DeliverableStore
    @ObservedObject var lectureStore: LectureStore
    private let phases = SemesterData.phases

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // ── Header ──
                VStack(spacing: 4) {
                    Text("Study Plan")
                        .font(.title2.bold())
                    Text("Apr 1 – May 25, 2026")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                // ── Phase blocks ──
                ForEach(phases) { phase in
                    phaseBlock(phase)
                }

                // ── Catch-up tracker ──
                catchUpSection

                // ── Key milestones ──
                milestonesSection
            }
            .padding()
        }
        .background(Color.clear)
    }

    // MARK: - Phase Block

    @ViewBuilder
    func phaseBlock(_ phase: StudyPhase) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                // Current indicator
                if phase.isCurrent {
                    Circle()
                        .fill(phase.color)
                        .frame(width: 10, height: 10)
                        .overlay(
                            Circle()
                                .stroke(phase.color.opacity(0.3), lineWidth: 3)
                        )
                }

                Text(phase.name)
                    .font(.headline)

                Spacer()

                Text(phase.dateRange)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text(phase.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            // Progress
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.gray.opacity(0.12))
                        .frame(height: 6)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(phase.color)
                        .frame(width: geo.size.width * phase.progress, height: 6)
                        .animation(.spring(response: 0.5), value: phase.progress)
                }
            }
            .frame(height: 6)

            // Deliverables in this phase
            let phaseDeliverables = store.deliverables
                .filter { $0.dueDate >= phase.startDate && $0.dueDate <= phase.endDate }
                .sorted { $0.dueDate < $1.dueDate }

            if !phaseDeliverables.isEmpty {
                VStack(spacing: 6) {
                    ForEach(phaseDeliverables) { d in
                        let course = SemesterData.allCourses.first { $0.id == d.courseId }
                        HStack(spacing: 8) {
                            Image(systemName: d.isCompleted ? "checkmark.circle.fill" : "circle")
                                .font(.caption)
                                .foregroundStyle(d.isCompleted ? .green : .gray)

                            Circle().fill(course?.color ?? .gray).frame(width: 6, height: 6)

                            Text(d.title)
                                .font(.caption)
                                .strikethrough(d.isCompleted)
                                .foregroundStyle(d.isCompleted ? .secondary : .primary)

                            Spacer()

                            Text(d.dateString)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding(.top, 4)
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(phase.isCurrent ? AnyShapeStyle(phase.color.opacity(0.06)) : AnyShapeStyle(.ultraThinMaterial))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(phase.isCurrent ? phase.color.opacity(0.3) : Color.clear, lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.05), radius: 6, y: 2)
        }
    }

    // MARK: - Catch-up Tracker

    var catchUpSection: some View {
        let catchUpCourses: [Course] = [SemesterData.ap, SemesterData.li, SemesterData.ref]

        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "arrow.counterclockwise")
                    .foregroundStyle(.orange)
                Text("LECTURE CATCH-UP")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            }

            Text("6 weeks of missed lectures to cover for AP, LI, and REF")
                .font(.caption)
                .foregroundStyle(.secondary)

            VStack(spacing: 10) {
                ForEach(catchUpCourses) { course in
                    let lectures = lectureStore.lecturesFor(course.id)
                    let done = lectures.filter(\.isCompleted).count
                    let total = lectures.count

                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 6) {
                            Circle().fill(course.color).frame(width: 8, height: 8)
                            Text(course.name)
                                .font(.caption.weight(.medium))
                            Spacer()
                            Text("\(done)/\(total)")
                                .font(.caption2.bold())
                                .foregroundStyle(.secondary)
                        }

                        // Lecture dots — tappable
                        let columns = Array(repeating: GridItem(.fixed(22), spacing: 4), count: min(lectures.count, 12))
                        LazyVGrid(columns: columns, spacing: 4) {
                            ForEach(lectures) { lecture in
                                Button {
                                    withAnimation(.spring(response: 0.3)) {
                                        lectureStore.toggle(lecture.id)
                                    }
                                } label: {
                                    Circle()
                                        .fill(lecture.isCompleted ? course.color : course.color.opacity(0.2))
                                        .frame(width: 20, height: 20)
                                        .overlay(
                                            Group {
                                                if lecture.isCompleted {
                                                    Image(systemName: "checkmark")
                                                        .font(.system(size: 9, weight: .bold))
                                                        .foregroundStyle(.white)
                                                } else {
                                                    Text("\(lecture.number)")
                                                        .font(.system(size: 9, weight: .bold))
                                                        .foregroundStyle(course.color)
                                                }
                                            }
                                        )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.orange.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.orange.opacity(0.15), lineWidth: 1)
                )
        }
    }

    // MARK: - Milestones

    var milestonesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "flag.fill")
                    .foregroundStyle(.purple)
                Text("KEY MILESTONES")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            }

            VStack(spacing: 8) {
                milestone("Apr 10", "RS Paper due", isPast: Date() > makeDate(2026, 4, 10))
                milestone("Apr 17-18", "RS Presentation", isPast: Date() > makeDate(2026, 4, 18))
                milestone("May 5", "Last day to drop courses", isPast: Date() > makeDate(2026, 5, 5))
                milestone("May 13", "AP + LI well-prepped target", isPast: Date() > makeDate(2026, 5, 13))
                milestone("May 19", "ACV Exam (open book)", isPast: Date() > makeDate(2026, 5, 19))
                milestone("May 20", "TRIPLE EXAM DAY", isPast: Date() > makeDate(2026, 5, 20), isHighlight: true)
                milestone("May 25", "VCL Final Submission", isPast: Date() > makeDate(2026, 5, 25))
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.05), radius: 6, y: 2)
        }
    }

    @ViewBuilder
    func milestone(_ date: String, _ label: String, isPast: Bool, isHighlight: Bool = false) -> some View {
        HStack(spacing: 10) {
            Image(systemName: isPast ? "checkmark.circle.fill" : "circle")
                .font(.caption)
                .foregroundStyle(isPast ? Color.green : isHighlight ? Color.red : Color.gray)

            Text(date)
                .font(.caption.monospaced().bold())
                .frame(width: 70, alignment: .leading)
                .foregroundStyle(isHighlight ? Color.red : Color.primary)

            Text(label)
                .font(.caption)
                .foregroundStyle(isPast ? Color.secondary : isHighlight ? Color.red : Color.primary)
                .fontWeight(isHighlight ? .bold : .regular)

            Spacer()
        }
    }
}
