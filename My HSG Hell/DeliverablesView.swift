import SwiftUI

struct DeliverablesView: View {
    @ObservedObject var store: DeliverableStore
    @State private var filterGroupOnly = false
    @State private var showCompleted = false

    private var filtered: [Deliverable] {
        store.deliverables
            .filter { showCompleted || !$0.isCompleted }
            .filter { !filterGroupOnly || $0.isGroupWork }
            .sorted { lhs, rhs in
                if lhs.isCompleted != rhs.isCompleted { return !lhs.isCompleted }
                return lhs.dueDate < rhs.dueDate
            }
    }

    private var completedCount: Int {
        store.deliverables.filter(\.isCompleted).count
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // ── Progress header ──
                progressHeader

                // ── Filters ──
                filters

                // ── Deliverable list ──
                ForEach(filtered) { deliverable in
                    deliverableRow(deliverable)
                }

                if filtered.isEmpty {
                    VStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.green)
                        Text(showCompleted ? "No deliverables match" : "All caught up!")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 40)
                }
            }
            .padding()
        }
        .background(Color.clear)
    }

    // MARK: - Progress Header

    var progressHeader: some View {
        VStack(spacing: 8) {
            HStack {
                Text("Deliverables")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .textCase(.uppercase)
                Spacer()
                Text("\(completedCount)/\(store.deliverables.count) done")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.gray.opacity(0.15))
                        .frame(height: 12)
                    RoundedRectangle(cornerRadius: 6)
                        .fill(
                            LinearGradient(colors: [.green, .blue],
                                           startPoint: .leading, endPoint: .trailing)
                        )
                        .frame(
                            width: geo.size.width * (store.deliverables.isEmpty ? 0 :
                                Double(completedCount) / Double(store.deliverables.count)),
                            height: 12
                        )
                        .animation(.spring(response: 0.4), value: completedCount)
                }
            }
            .frame(height: 12)
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        }
    }

    // MARK: - Filters

    var filters: some View {
        HStack(spacing: 10) {
            filterChip("All", isActive: !filterGroupOnly) {
                filterGroupOnly = false
            }
            filterChip("Group Only", systemImage: "person.2.fill", isActive: filterGroupOnly) {
                filterGroupOnly = true
            }
            Spacer()
            Toggle(isOn: $showCompleted) {
                Text("Done")
                    .font(.caption)
            }
            .toggleStyle(.button)
            .buttonStyle(.bordered)
            .tint(.secondary)
        }
    }

    @ViewBuilder
    func filterChip(_ label: String, systemImage: String? = nil, isActive: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 4) {
                if let img = systemImage {
                    Image(systemName: img).font(.caption2)
                }
                Text(label).font(.caption.weight(.medium))
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(isActive ? Color.accentColor.opacity(0.15) : Color.gray.opacity(0.08))
            .foregroundStyle(isActive ? Color.accentColor : .secondary)
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    // MARK: - Deliverable Row

    @ViewBuilder
    func deliverableRow(_ d: Deliverable) -> some View {
        let course = SemesterData.allCourses.first { $0.id == d.courseId }

        HStack(spacing: 14) {
            // Checkbox
            Button {
                store.toggle(d.id)
            } label: {
                Image(systemName: d.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(d.isCompleted ? .green : .gray.opacity(0.4))
            }
            .buttonStyle(.plain)

            // Course color bar
            RoundedRectangle(cornerRadius: 2)
                .fill(course?.color ?? .gray)
                .frame(width: 4, height: 44)

            // Info
            VStack(alignment: .leading, spacing: 3) {
                Text(d.title)
                    .font(.subheadline.weight(.medium))
                    .strikethrough(d.isCompleted, color: .secondary)
                    .foregroundStyle(d.isCompleted ? .secondary : .primary)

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

            // Date / countdown
            VStack(alignment: .trailing, spacing: 2) {
                if d.isCompleted {
                    Text("Done")
                        .font(.caption.bold())
                        .foregroundStyle(.green)
                } else if d.daysUntil < 0 {
                    Text("Overdue")
                        .font(.caption.bold())
                        .foregroundStyle(.red)
                } else if d.daysUntil == 0 {
                    Text("TODAY")
                        .font(.caption.bold())
                        .foregroundStyle(.red)
                } else {
                    Text("\(d.daysUntil) days")
                        .font(.caption.bold())
                        .foregroundStyle(d.daysUntil <= 5 ? .orange : .primary)
                }
                Text(d.dateString)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 14)
                .fill(d.isCompleted ? AnyShapeStyle(Color.green.opacity(0.04)) : AnyShapeStyle(.ultraThinMaterial))
                .shadow(color: .black.opacity(d.isCompleted ? 0.02 : 0.06), radius: 6, y: 2)
        }
    }
}
