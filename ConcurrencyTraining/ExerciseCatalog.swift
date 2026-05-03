//
//  ExerciseCatalog.swift
//  ConcurrencyTraining
//
//  Catalog of labs (see Swift_Concurrency_QA_Meet_Apple_Notion.md).
//

import SwiftUI

/// Stable identifier for navigation and the list.
enum ExerciseID: String, CaseIterable, Identifiable {
    case mainActorHop
    case mainThreadHitch
    case taskCancellation
    case taskLifetime
    case actorCounter
    case deinitCancel
    case parallelStorm
    case modelAsync
    case timeoutRace
    case batchedWork
    case actorBridge
    case disappearCancel
    case throwingTaskErrors

    var id: String { rawValue }

    var title: String {
        switch self {
        case .mainActorHop: return "01 — Hop to the MainActor"
        case .mainThreadHitch: return "02 — UI hitch (Instruments)"
        case .taskCancellation: return "03 — Cancel a search"
        case .taskLifetime: return "04 — `.task` lifetime"
        case .actorCounter: return "05 — Actor vs class"
        case .deinitCancel: return "06 — `deinit` and cancellation"
        case .parallelStorm: return "07 — Task storm (Instruments)"
        case .modelAsync: return "08 — Async work in the model"
        case .timeoutRace: return "09 — Timeout race"
        case .batchedWork: return "10 — Batched async jobs"
        case .actorBridge: return "11 — Actor → UI bridge"
        case .disappearCancel: return "12 — Cancel on disappear"
        case .throwingTaskErrors: return "13 — Surface async errors"
        }
    }

    var notionSection: String {
        switch self {
        case .mainActorHop: return "§2 Task { @MainActor } vs await MainActor.run"
        case .mainThreadHitch: return "§5 @MainActor task + heavy work"
        case .taskCancellation: return "§6 store and cancel a Task"
        case .taskLifetime: return "§9 SwiftUI `.task` and view hierarchy"
        case .actorCounter: return "§8 actor / too many actors"
        case .deinitCancel: return "§13 cancel in deinit, cooperative"
        case .parallelStorm: return "§5 profile before optimizing"
        case .modelAsync: return "§15 async API on the model"
        case .timeoutRace: return "§11 timeout / cancellation race"
        case .batchedWork: return "§19 batching vs one Task per item"
        case .actorBridge: return "§21 actor data in SwiftUI"
        case .disappearCancel: return "§20 dismiss / cancel wiring"
        case .throwingTaskErrors: return "§14 throwing Task errors"
        }
    }

    var level: Int {
        switch self {
        case .mainActorHop: return 1
        case .mainThreadHitch: return 2
        case .taskCancellation: return 3
        case .taskLifetime: return 4
        case .actorCounter: return 5
        case .deinitCancel: return 6
        case .parallelStorm: return 7
        case .modelAsync: return 8
        case .timeoutRace: return 9
        case .batchedWork: return 10
        case .actorBridge: return 11
        case .disappearCancel: return 12
        case .throwingTaskErrors: return 13
        }
    }

    @MainActor
    @ViewBuilder
    func destination(showSolution: Bool) -> some View {
        switch self {
        case .mainActorHop:
            if showSolution { Solution01_MainActorHopView() } else { Exercise01_MainActorHopView() }
        case .mainThreadHitch:
            if showSolution { Solution02_MainThreadHitchView() } else { Exercise02_MainThreadHitchView() }
        case .taskCancellation:
            if showSolution { Solution03_TaskCancellationView() } else { Exercise03_TaskCancellationView() }
        case .taskLifetime:
            if showSolution { Solution04_TaskLifetimeView() } else { Exercise04_TaskLifetimeView() }
        case .actorCounter:
            if showSolution { Solution05_ActorCounterView() } else { Exercise05_ActorCounterView() }
        case .deinitCancel:
            if showSolution { Solution06_DeinitCancelView() } else { Exercise06_DeinitCancelView() }
        case .parallelStorm:
            if showSolution { Solution07_ParallelStormView() } else { Exercise07_ParallelStormView() }
        case .modelAsync:
            if showSolution { Solution08_ModelAsyncView() } else { Exercise08_ModelAsyncView() }
        case .timeoutRace:
            if showSolution { Solution09_TimeoutRaceView() } else { Exercise09_TimeoutRaceView() }
        case .batchedWork:
            if showSolution { Solution10_BatchedWorkView() } else { Exercise10_BatchedWorkView() }
        case .actorBridge:
            if showSolution { Solution11_ActorBridgeView() } else { Exercise11_ActorBridgeView() }
        case .disappearCancel:
            if showSolution { Solution12_DisappearCancelView() } else { Exercise12_DisappearCancelView() }
        case .throwingTaskErrors:
            if showSolution { Solution13_ThrowingTaskErrorsView() } else { Exercise13_ThrowingTaskErrorsView() }
        }
    }
}
