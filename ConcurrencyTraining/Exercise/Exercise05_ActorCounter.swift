//
//  Exercise05_ActorCounter.swift
//  ConcurrencyTraining
//
//  Goal: serialize concurrent increments (actor vs class).
//

import Observation
import SwiftUI

/// File-scope `nonisolated` keeps this work off default module MainActor isolation (Swift 6).
nonisolated private func exercise05_runConcurrentBumps() async -> Int {
    final class UnsafeCounter: @unchecked Sendable {
        nonisolated(unsafe) private var value = 0
        nonisolated func bump() { value += 1 }
        nonisolated func current() -> Int { value }
    }
    let counter = UnsafeCounter()
    await withTaskGroup(of: Void.self) { group in
        for _ in 0..<10_000 {
            group.addTask { [counter] in
                counter.bump()
            }
        }
    }
    return counter.current()
}

@MainActor
@Observable
final class Exercise05_ActorCounterViewModel {
    var displayed = 0

    func runBurst() async {
        displayed = await exercise05_runConcurrentBumps()
    }
}

struct Exercise05_ActorCounterView: View {
    @State private var viewModel = Exercise05_ActorCounterViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Value: \(viewModel.displayed) (expected 10_000)")
                .font(.headline)
            Button("10,000 concurrent increments") {
                Task { await viewModel.runBurst() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Exercise 05") {
    Exercise05_ActorCounterView()
}

// HINTS:
// - Notion §8: an actor serializes access to its state.
// - Replace the nested `UnsafeCounter` with an `actor` (and `await` each bump) for a correct total of 10_000.
