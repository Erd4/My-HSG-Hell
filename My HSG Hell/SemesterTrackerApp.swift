import SwiftUI

enum AppTab: Hashable {
    case dashboard, lectures, exams, tasks, plan
}

@main
struct SemesterTrackerApp: App {
    @StateObject private var store = DeliverableStore()
    @StateObject private var lectureStore = LectureStore()
    @State private var selectedTab: AppTab = .dashboard
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            TabView(selection: $selectedTab) {
                DashboardView(store: store, lectureStore: lectureStore, selectedTab: $selectedTab)
                    .tabItem {
                        Label("Dashboard", systemImage: "square.grid.2x2.fill")
                    }
                    .tag(AppTab.dashboard)

                LecturesView(store: lectureStore)
                    .tabItem {
                        Label("Lectures", systemImage: "book.fill")
                    }
                    .tag(AppTab.lectures)

                ExamsView()
                    .tabItem {
                        Label("Exams", systemImage: "calendar.badge.clock")
                    }
                    .tag(AppTab.exams)

                DeliverablesView(store: store)
                    .tabItem {
                        Label("Tasks", systemImage: "checklist")
                    }
                    .tag(AppTab.tasks)

                TimelineView(store: store, lectureStore: lectureStore)
                    .tabItem {
                        Label("Plan", systemImage: "chart.line.uptrend.xyaxis")
                    }
                    .tag(AppTab.plan)
            }
            .tint(.blue)
            .onAppear {
                NotificationManager.shared.requestPermission()
            }
            .onChange(of: scenePhase) { _, newPhase in
                if newPhase == .active {
                    // Reschedule notifications whenever app comes to foreground
                    NotificationManager.shared.scheduleAll()
                }
            }
        }
    }
}
