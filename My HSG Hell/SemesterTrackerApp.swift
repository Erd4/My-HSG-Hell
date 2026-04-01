import SwiftUI

@main
struct SemesterTrackerApp: App {
    @StateObject private var store = DeliverableStore()

    var body: some Scene {
        WindowGroup {
            TabView {
                DashboardView(store: store)
                    .tabItem {
                        Label("Dashboard", systemImage: "square.grid.2x2.fill")
                    }

                ExamsView()
                    .tabItem {
                        Label("Exams", systemImage: "calendar.badge.clock")
                    }

                DeliverablesView(store: store)
                    .tabItem {
                        Label("Tasks", systemImage: "checklist")
                    }

                TimelineView(store: store)
                    .tabItem {
                        Label("Plan", systemImage: "chart.line.uptrend.xyaxis")
                    }
            }
            .tint(.blue)
        }
    }
}
