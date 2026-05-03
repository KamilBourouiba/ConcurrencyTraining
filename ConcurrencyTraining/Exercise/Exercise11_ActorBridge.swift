//
//  Exercise11_ActorBridge.swift
//  ConcurrencyTraining
//
//  Goal: await across the actor boundary when reflecting state in SwiftUI (Notion §21).
//

import Observation
import SwiftUI

private actor ScoreStore {
    private var score = 0
    func bump() { score += 1 }
    func current() -> Int { score }
}

@MainActor
@Observable
final class Exercise11_ActorBridgeViewModel {
    private let store = ScoreStore()
    var displayed: Int = 0

    /// EXERCISE: after bumping the actor, refresh `displayed` from `store.current()`.
    func tapPlus() {
        Task {
            await store.bump()
        }
    }
}

struct Exercise11_ActorBridgeView: View {
    @State private var viewModel = Exercise11_ActorBridgeViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Displayed: \(viewModel.displayed)")
                .font(.title2.monospaced())
            Button("+1") {
                viewModel.tapPlus()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Exercise 11") {
    Exercise11_ActorBridgeView()
}

// HINTS:
// - `bump()` changes actor-isolated state; your UI property stays stale until you `await` a read.
// - Prefer one `async` method on the view model that sequences bump + reload.
