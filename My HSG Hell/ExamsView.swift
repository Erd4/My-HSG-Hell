import SwiftUI

struct ExamsView: View {
    private let exams = SemesterData.exams.sorted { $0.date < $1.date }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // ── Header ──
                VStack(spacing: 4) {
                    Text("Exam Schedule")
                        .font(.title2.bold())
                    Text("FS 2026")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.bottom, 4)

                // ── Exam cards ──
                ForEach(exams) { exam in
                    examCard(exam)
                }

                // ── Format legend ──
                formatLegend
            }
            .padding()
        }
        .background(Color.clear)
    }

    // MARK: - Exam Card

    @ViewBuilder
    func examCard(_ exam: Exam) -> some View {
        VStack(spacing: 0) {
            // Top colored bar
            Rectangle()
                .fill(exam.course.color)
                .frame(height: 4)

            VStack(alignment: .leading, spacing: 12) {
                // Header row
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(exam.course.name)
                            .font(.headline)
                        Text(exam.course.shortName)
                            .font(.caption.bold())
                            .foregroundStyle(exam.course.color)
                    }
                    Spacer()

                    // Countdown badge
                    if exam.isPast {
                        Text("DONE")
                            .font(.caption.bold())
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.green.opacity(0.15))
                            .foregroundStyle(.green)
                            .clipShape(Capsule())
                    } else {
                        VStack(spacing: 0) {
                            Text("\(exam.daysUntil)")
                                .font(.title.bold())
                                .foregroundStyle(exam.daysUntil <= 7 ? .red : exam.course.color)
                            Text("days")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Divider()

                // Details grid
                HStack(spacing: 20) {
                    detailItem(icon: "calendar", label: "Date", value: exam.dateString)
                    detailItem(icon: "clock", label: "Time", value: exam.timeString)
                    detailItem(icon: "percent", label: "Weight", value: exam.weight)
                }

                // Format badge
                HStack(spacing: 8) {
                    Label(exam.format.rawValue, systemImage: exam.format.icon)
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(formatColor(exam.format).opacity(0.12))
                        .foregroundStyle(formatColor(exam.format))
                        .clipShape(Capsule())

                    if exam.format == .openBook {
                        Text("Needs notes prep")
                            .font(.caption2)
                            .foregroundStyle(.orange)
                    }
                }

                // Notes
                if !exam.notes.isEmpty {
                    Text(exam.notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .padding(.top, 2)
                }
            }
            .padding()
        }
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    @ViewBuilder
    func detailItem(icon: String, label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Label(label, systemImage: icon)
                .font(.caption2)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.caption.weight(.medium))
        }
    }

    func formatColor(_ format: ExamFormat) -> Color {
        switch format {
        case .closedBook: return .blue
        case .openBook: return .orange
        case .oral: return .purple
        case .written: return .teal
        }
    }

    // MARK: - Legend

    var formatLegend: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("EXAM FORMATS")
                .font(.caption2.bold())
                .foregroundStyle(.secondary)

            HStack(spacing: 16) {
                legendItem(icon: "lock.fill", label: "Closed Book", color: .blue)
                legendItem(icon: "book.fill", label: "Open Book", color: .orange)
                legendItem(icon: "mic.fill", label: "Oral", color: .purple)
            }

            Text("Only ACV (May 19) is open book — prep notes + Excel templates in advance.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .padding(.top, 2)
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.gray.opacity(0.06))
        }
    }

    @ViewBuilder
    func legendItem(icon: String, label: String, color: Color) -> some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.caption2)
                .foregroundStyle(color)
            Text(label)
                .font(.caption2)
        }
    }
}
