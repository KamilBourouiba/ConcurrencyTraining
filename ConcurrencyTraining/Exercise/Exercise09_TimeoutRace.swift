//
//  Exercise09_TimeoutRace.swift
//  ConcurrencyTraining
//
//  Goal: approximate a timeout with structured concurrency (Notion §11).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise09_TimeoutRaceViewModel {
    var outcome: String = "—"

    /// EXERCISE: return within ~0.5s with "Timed out" if `slowFetch` is still running; otherwise return its value.
    func start() async {
        let value = await Self.slowFetch()
        outcome = value
    }

    nonisolated private static func slowFetch() async -> String {
        try? await Task.sleep(for: .seconds(3))
        return "Data"
    }
}

struct Exercise09_TimeoutRaceView: View {
    @State private var viewModel = Exercise09_TimeoutRaceViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text(viewModel.outcome)
                .font(.headline)
            Button("Start fetch") {
                Task { await viewModel.start() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Exercise 09") {
    Exercise09_TimeoutRaceView()
}

// HINTS:
// - Use `withThrowingTaskGroup` (or a non-throwing group + a sentinel) to race `slowFetch` against `Task.sleep`.
// - Cancel the group once you take the first finished result so the slow task stops cooperatively.
