import SwiftUI
import Combine

/// Persists lecture completion state using UserDefaults.
class LectureStore: ObservableObject {
    @Published var lectures: [Lecture]

    private let storageKey = "lecture_completions"

    init() {
        var items = SemesterData.allLectures

        if let data = UserDefaults.standard.data(forKey: storageKey),
           let completions = try? JSONDecoder().decode([String: Bool].self, from: data) {
            for i in items.indices {
                if let done = completions[items[i].id] {
                    items[i].isCompleted = done
                }
            }
        }

        self.lectures = items
    }

    func toggle(_ id: String) {
        guard let idx = lectures.firstIndex(where: { $0.id == id }) else { return }
        lectures[idx].isCompleted.toggle()
        save()
    }

    func lecturesFor(_ courseId: String) -> [Lecture] {
        lectures.filter { $0.courseId == courseId }.sorted { $0.date < $1.date }
    }

    func progress(for courseId: String) -> Double {
        let courseLectures = lecturesFor(courseId)
        guard !courseLectures.isEmpty else { return 0 }
        let completed = courseLectures.filter(\.isCompleted).count
        return Double(completed) / Double(courseLectures.count)
    }

    func completedCount(for courseId: String) -> Int {
        lecturesFor(courseId).filter(\.isCompleted).count
    }

    func totalCount(for courseId: String) -> Int {
        lecturesFor(courseId).count
    }

    var overallProgress: Double {
        guard !lectures.isEmpty else { return 0 }
        let completed = lectures.filter(\.isCompleted).count
        return Double(completed) / Double(lectures.count)
    }

    private func save() {
        var completions: [String: Bool] = [:]
        for l in lectures { completions[l.id] = l.isCompleted }
        if let data = try? JSONEncoder().encode(completions) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
}
