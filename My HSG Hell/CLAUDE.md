# My HSG Hell — Semester Tracker App

## What this is
A SwiftUI app for tracking Alex's FS2026 semester at HSG (University of St. Gallen). Mac + iPhone with iCloud sync. Built April 2026.

## Project structure
```
SemesterTrackerApp.swift   — @main entry, TabView with 5 tabs
Models.swift               — Course, Exam, Lecture, Deliverable, StudyPhase, ECTSWeek structs + ExamFormat enum
SemesterData.swift         — All hardcoded semester data (courses, exams, lectures, deliverables, phases)
DeliverableStore.swift     — ObservableObject persisting deliverable checklist via iCloud + UserDefaults
LectureStore.swift         — ObservableObject persisting lecture checklist via iCloud + UserDefaults
DashboardView.swift        — Hero countdown, lecture progress, ECTS ring, phase progress, upcoming tasks, May 20 warning
LecturesView.swift         — Per-course progress rings, expandable lecture lists with checkboxes
ExamsView.swift            — Exam cards with format badges, countdown, weight, notes
DeliverablesView.swift     — Filterable checklist (group/all, show completed), progress bar
TimelineView.swift         — Study phases, interactive catch-up tracker, milestones
```

## Key semester data
- **7 active courses** (AP, LI, REF, ACV, BF, VCL, RS) + 1 dropped (Financial Econometrics)
- **55 total lectures** across 6 courses (RS has no tracked lectures)
- **Triple exam day: May 20** — Asset Pricing (12:15), Life Insurance (14:15), Real Estate Finance (16:15) — all CLOSED BOOK
- **ACV exam: May 19** — OPEN BOOK (Excel required, needs notes prep)
- **VCL oral exam: ~May 26**
- **BF exam: ~early June** (central exam period, date TBC)
- **Research Seminar**: paper due Apr 10, presentation Apr 17-18 (group work with Giovanni & Noel)
- Each course = 4 ECTS except RS = 3 ECTS. Need 25 ECTS total.

## Lecture schedule
- **AP**: 11 lectures, Wed 10:15, Feb 18 – May 13 (Easter break Apr 8+15)
- **LI**: 12 lectures, Wed 14:15, Feb 18 – May 20 (Easter break Apr 8+15)
- **REF**: 11 lectures, Wed 16:15 + some Mon doubles, Feb 18 – May 6
- **ACV**: 11 sessions, Mon+Tue 08:15, Apr 13 – May 18 (block course)
- **BF**: 6 teaching days, Mar 30 – Apr 2 block + Apr 9-10 presentations
- **VCL**: 4 lab days, Apr 7–10

## Storage
- Both stores (DeliverableStore, LectureStore) use `UserDefaults` for persistence
- Works independently on Mac and iPhone (no cross-device sync — would need paid Apple Developer account for iCloud)
- If paid account becomes available, upgrade to `NSUbiquitousKeyValueStore` for iCloud key-value sync

## Tech notes
- SwiftUI, targets macOS 14+ / iOS 17+
- No external dependencies
- Uses `Color.clear` for backgrounds (not `Color(.systemBackground)` — breaks on Mac)
- Dates use `Europe/Zurich` timezone via `makeDate()` helper in Models.swift
- Cross-platform: avoid UIKit/AppKit-specific APIs

## User context
- Alex is a finance (MBF) student with ADHD
- Missed first 6 weeks of AP, LI, REF lectures — catching up from slides
- Applying for M&A internships simultaneously
- Prefers closed-book exams, late-night study schedule (10am–midnight+)
- Study plan has 4 phases: Group Work Crunch (Apr 1-18), Deep Catch-up (Apr 19-May 4), Exam Sprint (May 5-20), VCL Final (May 21-25)

## When editing
- Update `SemesterData.swift` when dates/courses/deliverables/lectures change
- Views pull from SemesterData — no hardcoded data in views
- DeliverableStore and LectureStore wrap SemesterData with persistence + sync
- Test on Mac first (Cmd+R), then iPhone if needed
- After adding iCloud capability, test sync by running on both devices
