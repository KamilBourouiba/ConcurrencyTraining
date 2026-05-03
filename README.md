# ConcurrencyTraining

A small **SwiftUI** app for learning **Swift concurrency** and **MVVM**, with paired **Exercise** and **Solution** labs. Topics align with Apple’s *Meet with Apple*–style Q&A notes in `Swift_Concurrency_QA_Meet_Apple_Notion.md`.

## Requirements

- **Xcode** with the iOS SDK shipped with your project (this template targets a recent iOS / Swift toolchain; adjust deployment in Xcode if needed).
- Swift **6** / strict concurrency settings may surface extra diagnostics—labs are written to compile under typical **default MainActor isolation** app targets.

## What’s in the repo

| Area | Purpose |
|------|--------|
| **`ConcurrencyTraining/`** | App target: shell UI, catalog, MVVM types. |
| **`ConcurrencyTraining/Exercise/`** | Stub / “wrong” patterns to fix; hints live in comments **below** each `#Preview`. |
| **`ConcurrencyTraining/Solution/`** | Reference implementations. |
| **`ConcurrencyTraining/Support/`** | Shared helpers (e.g. cancellable task handle). |
| **`Swift_Concurrency_QA_Meet_Apple_Notion.md`** | Session notes (Notion-ready export). |

## How to use it

1. Open **`ConcurrencyTraining.xcodeproj`** in Xcode.
2. Run the **ConcurrencyTraining** scheme on the simulator or a device.
3. Pick a lab from the list; **tap** a row to push the detail screen.
4. Toggle **Solution** in the toolbar to compare your **`Exercise/`** work with **`Solution/`** behavior.
5. For performance-oriented labs, use **Instruments** (e.g. Time Profiler, concurrency-related templates when available).

## Labs (high level)

Progressive exercises cover, among other things:

- Hopping to the **MainActor** after background work  
- Avoiding **main-thread hitches** and **task storms**  
- **Task cancellation**, **`.task` lifetime**, **`deinit` + cancel**  
- **Actors** vs shared mutable state  
- **Timeouts**, **batching**, **actor → UI** bridges  
- **Surfacing errors** from async work  

See **`ExerciseCatalog.swift`** for titles and links to Notion section strings.

## License

Add a license file if you redistribute this template (e.g. MIT). None is implied by default.
