//
//  Exercise02_MainThreadHitch.swift
//  ConcurrencyTraining
//
//  Goal: avoid a large synchronous computation on the UI thread (profile with Instruments).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise02_MainThreadHitchViewModel {
    var resultText: String = "—"
    var isBusy = false

    /// EXERCISE: the button freezes the UI. Move the work off the MainActor (see Notion §4–§5).
    func computeTapped() {
        isBusy = true
        Task { @MainActor in
            let value = Self.heavySum()
            resultText = "Sum = \(value)"
            isBusy = false
        }
    }

    nonisolated private static func heavySum() -> Int {
        (0..<12_000_000).reduce(0, +)
    }
}

struct Exercise02_MainThreadHitchView: View {
    @State private var viewModel = Exercise02_MainThreadHitchViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Result: \(viewModel.resultText)")
                .font(.headline)
            if viewModel.isBusy {
                ProgressView("Computing…")
            }
            Button("Compute (heavy)") {
                viewModel.computeTapped()
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isBusy)
        }
        .padding()
    }
}

#Preview("Exercise 02") {
    Exercise02_MainThreadHitchView()
}

// HINTS — Instruments:
// - Time Profiler: watch the Main Thread during the computation.
// - The Apple session stresses measuring before sprinkling `await` or `@concurrent` at random.
// - Idea: an `async` function that runs off the MainActor, then a single UI update.
