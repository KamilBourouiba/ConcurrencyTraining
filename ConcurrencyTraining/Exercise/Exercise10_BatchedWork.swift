//
//  Exercise10_BatchedWork.swift
//  ConcurrencyTraining
//
//  Goal: avoid unbounded fan-out when processing many async items (Notion §19).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise10_BatchedWorkViewModel {
    var finished: Int = 0
    private let totalJobs = 72

    /// EXERCISE: this schedules every job inside one group at once. Refactor to bounded batches (e.g. width 8).
    func runAll() async {
        finished = 0
        await withTaskGroup(of: Void.self) { group in
            for _ in 0..<totalJobs {
                group.addTask { @MainActor [weak self] in
                    guard let self else { return }
                    await Self.oneJob()
                    self.finished += 1
                }
            }
        }
    }

    nonisolated private static func oneJob() async {
        try? await Task.sleep(for: .milliseconds(40))
    }
}

struct Exercise10_BatchedWorkView: View {
    @State private var viewModel = Exercise10_BatchedWorkViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Finished: \(viewModel.finished) / 72")
            Button("Process all jobs") {
                Task { await viewModel.runAll() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Exercise 10") {
    Exercise10_BatchedWorkView()
}

// HINTS:
// - Outer loop over batch ranges; inner `withTaskGroup` only schedules up to `batchWidth` tasks at a time.
// - Profile with Instruments: compare concurrent task count vs the bounded approach.
