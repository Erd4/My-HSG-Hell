# SemesterTracker — Xcode Setup (5 minutes)

## What you'll get
A native app on Mac + iPhone with 4 tabs:
- **Dashboard** — exam countdown, ECTS ring, current study phase, upcoming tasks
- **Exams** — all 6 exams with formats, weights, countdowns
- **Tasks** — checklist for deliverables (tap to check off, persists between launches)
- **Plan** — study phases, catch-up tracker, milestones

## Steps

### 1. Create new project
1. Open **Xcode**
2. File → New → Project
3. Choose **App** (under Multiplatform or iOS)
4. Settings:
   - Product Name: `SemesterTracker`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Uncheck "Include Tests"
5. Save it anywhere (e.g. Desktop)

### 2. Replace the files
1. In Xcode's left sidebar, **delete** the auto-generated `ContentView.swift` (Move to Trash)
2. Also delete the auto-generated `SemesterTrackerApp.swift` (Move to Trash)
3. Drag ALL 7 `.swift` files from this folder into the Xcode project sidebar:
   - `Models.swift`
   - `SemesterData.swift`
   - `DeliverableStore.swift`
   - `DashboardView.swift`
   - `ExamsView.swift`
   - `DeliverablesView.swift`
   - `TimelineView.swift`
   - `SemesterTrackerApp.swift`
4. When prompted, check **"Copy items if needed"** and make sure your target is selected

### 3. Run on Mac
- Select **"My Mac"** as the run destination (top bar)
- Hit ▶️ (Cmd+R)
- Done! App opens on your Mac.

### 4. Run on iPhone (free)
1. Plug in your iPhone via USB
2. On iPhone: Settings → Privacy & Security → Developer Mode → ON (restart required)
3. In Xcode top bar, select your iPhone as the destination
4. Xcode → Settings → Accounts → Add your Apple ID (if not added)
5. In project settings → Signing & Capabilities → Team → Select "Personal Team"
6. Hit ▶️
7. First time: iPhone will ask you to trust the developer in Settings → General → VPN & Device Management
8. App installs and runs!

> **Note:** With the free Apple ID, the app expires after 7 days and you'll need to re-run from Xcode. If you have an Apple Developer account ($99/yr), it stays permanently.

## Minimum requirements
- Xcode 15+
- iOS 17+ / macOS 14+
- Swift 5.9+
