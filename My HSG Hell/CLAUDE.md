# My HSG Hell — Semester Tracker App

## What this is
A SwiftUI app for tracking Alex's FS2026 semester at HSG (University of St. Gallen). Mac + iPhone. Built April 2026.

## Project structure
```
SemesterTrackerApp.swift   — @main entry, TabView with 4 tabs
Models.swift               — Course, Exam, Deliverable, StudyPhase, ECTSWeek structs + ExamFormat enum
SemesterData.swift         — All hardcoded semester data (courses, exams, deliverables, phases)
DeliverableStore.swift     — ObservableObject persisting checklist state via UserDefaults
DashboardView.swift        — Hero countdown, ECTS ring, phase progress, upcoming tasks, May 20 warning
ExamsView.swift            — Exam cards with format badges, countdown, weight, notes
DeliverablesView.swift     — Filterable checklist (group/all, show completed), progress bar
TimelineView.swift         — Study phases, catch-up tracker, milestones
```

## Key semester data
- **7 active courses** (AP, LI, REF, ACV, BF, VCL, RS) + 1 dropped (Financial Econometrics)
- **Triple exam day: May 20** — Asset Pricing (12:15), Life Insurance (14:15), Real Estate Finance (16:15) — all CLOSED BOOK
- **ACV exam: May 19** — OPEN BOOK (Excel required, needs notes prep)
- **VCL oral exam: ~May 26**
- **BF exam: ~early June** (central exam period, date TBC)
- **Research Seminar**: paper due Apr 10, presentation Apr 17-18 (group work with Giovanni & Noel)
- Each course = 4 ECTS except RS = 3 ECTS. Need 25 ECTS total.

## Tech notes
- SwiftUI, targets macOS 14+ / iOS 17+
- No external dependencies
- Uses `UserDefaults` for persistence (no CoreData/SwiftData)
- Use `Color.clear` for backgrounds (not `Color(.systemBackground)` — breaks on Mac)
- Dates use `Europe/Zurich` timezone via `makeDate()` helper in Models.swift
- Cross-platform: avoid UIKit/AppKit-specific APIs

## User context
- Alex is a finance (MBF) student with ADHD
- Missed first 6 weeks of AP, LI, REF lectures — catching up from slides
- Applying for M&A internships simultaneously
- Prefers closed-book exams, late-night study schedule (10am–midnight+)
- Study plan has 4 phases: Group Work Crunch (Apr 1-18), Deep Catch-up (Apr 19-May 4), Exam Sprint (May 5-20), VCL Final (May 21-25)

## When editing
- Update `SemesterData.swift` when dates/courses/deliverables change
- Views pull from SemesterData — no hardcoded data in views
- DeliverableStore wraps SemesterData.deliverables with persistence
- Test on Mac first (Cmd+R), then iPhone if needed
