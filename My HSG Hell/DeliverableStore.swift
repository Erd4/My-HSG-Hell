import SwiftUI
import Combine

/// Persists deliverable completion state using UserDefaults.
class DeliverableStore: ObservableObject {
    @Published var deliverables: [Deliverable]

    private let storageKey = "deliverable_completions"

    init() {
        var items = SemesterData.deliverables

        if let data = UserDefaults.standard.data(forKey: storageKey),
           let completions = try? JSONDecoder().decode([String: Bool].self, from: data) {
            for i in items.indices {
                if let done = completions[items[i].id] {
                    items[i].isCompleted = done
                }
            }
        }

        self.deliverables = items
    }

    func toggle(_ id: String) {
        guard let idx = deliverables.firstIndex(where: { $0.id == id }) else { return }
        deliverables[idx].isCompleted.toggle()
        save()
    }

    private func save() {
        var completions: [String: Bool] = [:]
        for d in deliverables { completions[d.id] = d.isCompleted }
        if let data = try? JSONEncoder().encode(completions) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
}
