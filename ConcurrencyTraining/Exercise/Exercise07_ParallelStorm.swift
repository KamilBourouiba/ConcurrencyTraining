//
//  Exercise07_ParallelStorm.swift
//  ConcurrencyTraining
//
//  Goal: cap parallelism (Instruments: Swift Concurrency / time profile).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise07_ParallelStormViewModel {
    var done = 0

    /// EXERCISE: replace the task storm with a bounded group (e.g. 4 at a time).
    func launchStorm() async {
        done = 0
        for _ in 0..<64 {
            Task { @MainActor in
                await Self.unitOfWork()
                done += 1
            }
        }
    }

    nonisolated private static func unitOfWork() async {
        try? await Task.sleep(for: .milliseconds(80))
    }
}

struct Exercise07_ParallelStormView: View {
    @State private var viewModel = Exercise07_ParallelStormViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Completed: \(viewModel.done) / 64")
            Button("Launch storm") {
                Task { await viewModel.launchStorm() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Exercise 07") {
    Exercise07_ParallelStormView()
}

// HINTS — Instruments:
// - Look at active task count / backlog (Swift Concurrency instrument template if available).
// - `withTaskGroup` avoids saturating the executor while keeping bounded parallelism.
