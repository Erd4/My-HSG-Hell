import SwiftUI

struct LecturesView: View {
    @ObservedObject var store: LectureStore
    @State private var expandedCourse: String? = nil
    @State private var showCompleted = false

    private let courseOrder: [Course] = [
        SemesterData.ap, SemesterData.li, SemesterData.ref,
        SemesterData.acv, SemesterData.bf, SemesterData.vcl
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // ── Overall progress ──
                overallHeader

                // ── Per-course cards ──
                ForEach(courseOrder) { course in
                    courseCard(course)
                }
            }
            .padding()
        }
        .background(Color.clear)
    }

    // MARK: - Overall Header

    var overallHeader: some View {
        VStack(spacing: 10) {
            HStack {
                Text("Lectures")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .textCase(.uppercase)
                Spacer()

                let total = store.lectures.count
                let done = store.lectures.filter(\.isCompleted).count
                Text("\(done)/\(total) reviewed")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            }

            // Overall progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.gray.opacity(0.15))
                        .frame(height: 12)
                    RoundedRectangle(cornerRadius: 6)
                        .fill(
                            LinearGradient(colors: [.purple, .blue],
                                           startPoint: .leading, endPoint: .trailing)
                        )
                        .frame(width: geo.size.width * store.overallProgress, height: 12)
                        .animation(.spring(response: 0.4), value: store.overallProgress)
                }
            }
            .frame(height: 12)

            // Toggle for showing completed
            HStack {
                Spacer()
                Toggle(isOn: $showCompleted) {
                    Text("Show done")
                        .font(.caption)
                }
                .toggleStyle(.button)
                .buttonStyle(.bordered)
                .tint(.secondary)
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        }
    }

    // MARK: - Course Card

    @ViewBuilder
    func courseCard(_ course: Course) -> some View {
        let lectures = store.lecturesFor(course.id)
        let completed = lectures.filter(\.isCompleted).count
        let total = lectures.count
        let progress = total > 0 ? Double(completed) / Double(total) : 0
        let isExpanded = expandedCourse == course.id

        VStack(spacing: 0) {
            // Top color bar
            Rectangle()
                .fill(course.color)
                .frame(height: 4)

            VStack(alignment: .leading, spacing: 12) {
                // Header — tappable to expand
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                        expandedCourse = isExpanded ? nil : course.id
                    }
                } label: {
                    HStack(spacing: 12) {
                        // Course name + count
                        VStack(alignment: .leading, spacing: 3) {
                            Text(course.name)
                                .font(.headline)
                                .foregroundStyle(.primary)
                            Text("\(course.shortName) • \(completed)/\(total) done")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        // Circular progress
                        ZStack {
                            Circle()
                                .stroke(Color.gray.opacity(0.15), lineWidth: 5)
                                .frame(width: 44, height: 44)
                            Circle()
                                .trim(from: 0, to: progress)
                                .stroke(course.color, style: StrokeStyle(lineWidth: 5, lineCap: .round))
                                .frame(width: 44, height: 44)
                                .rotationEffect(.degrees(-90))
                                .animation(.spring(response: 0.5), value: progress)
                            Text("\(Int(progress * 100))%")
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundStyle(course.color)
                        }

                        Image(systemName: "chevron.right")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)
                            .rotationEffect(.degrees(isExpanded ? 90 : 0))
                            .animation(.spring(response: 0.3), value: isExpanded)
                    }
                }
                .buttonStyle(.plain)

                // Progress bar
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

                // Expanded lecture list
                if isExpanded {
                    Divider()

                    VStack(spacing: 2) {
                        ForEach(lectures) { lecture in
                            if showCompleted || !lecture.isCompleted {
                                lectureRow(lecture, course: course)
                            }
                        }

                        let visibleCount = showCompleted ? lectures.count : lectures.filter { !$0.isCompleted }.count
                        if visibleCount == 0 {
                            HStack {
                                Spacer()
                                VStack(spacing: 4) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.title3)
                                        .foregroundStyle(.green)
                                    Text("All reviewed!")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                            }
                            .padding(.vertical, 12)
                        }
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }
            }
            .padding()
        }
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(isExpanded ? AnyShapeStyle(course.color.opacity(0.04)) : AnyShapeStyle(.ultraThinMaterial))
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    // MARK: - Lecture Row

    @ViewBuilder
    func lectureRow(_ lecture: Lecture, course: Course) -> some View {
        HStack(spacing: 12) {
            // Checkbox
            Button {
                withAnimation(.spring(response: 0.3)) {
                    store.toggle(lecture.id)
                }
            } label: {
                Image(systemName: lecture.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(lecture.isCompleted ? .green : .gray.opacity(0.4))
                    .contentTransition(.symbolEffect(.replace))
            }
            .buttonStyle(.plain)

            // Lecture info
            VStack(alignment: .leading, spacing: 2) {
                Text(lecture.title)
                    .font(.subheadline.weight(.medium))
                    .strikethrough(lecture.isCompleted, color: .secondary)
                    .foregroundStyle(lecture.isCompleted ? .secondary : .primary)

                HStack(spacing: 6) {
                    Text(lecture.dateString)
                        .font(.caption2)
                        .foregroundStyle(.secondary)

                    if lecture.isDoubleSession {
                        Text("DOUBLE")
                            .font(.system(size: 9, weight: .bold))
                            .padding(.horizontal, 5)
                            .padding(.vertical, 1)
                            .background(course.color.opacity(0.15))
                            .foregroundStyle(course.color)
                            .clipShape(Capsule())
                    }
                }
            }

            Spacer()

            // Status
            if lecture.isCompleted {
                Image(systemName: "checkmark")
                    .font(.caption.bold())
                    .foregroundStyle(.green)
            } else if lecture.isPast {
                Text("missed")
                    .font(.caption2.bold())
                    .foregroundStyle(.orange)
            } else {
                Text("in \(lecture.daysUntil)d")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 4)
    }
}
