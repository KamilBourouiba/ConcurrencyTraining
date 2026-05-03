//
//  Solution05_ActorCounter.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution05_ActorCounterViewModel {
    var displayed = 0

    func runBurst() async {
        displayed = await Self.runConcurrentBumps()
    }

    /// Nested `actor` stays off the module’s default MainActor isolation when created from this `nonisolated` context.
    nonisolated private static func runConcurrentBumps() async -> Int {
        actor LocalCounter {
            private var value = 0
            func bump() { value += 1 }
            func current() -> Int { value }
        }
        let counter = LocalCounter()
        await withTaskGroup(of: Void.self) { group in
            for _ in 0..<10_000 {
                group.addTask { [counter] in
                    await counter.bump()
                }
            }
        }
        return await counter.current()
    }
}

struct Solution05_ActorCounterView: View {
    @State private var viewModel = Solution05_ActorCounterViewModel()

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

#Preview("Solution 05") {
    Solution05_ActorCounterView()
}
