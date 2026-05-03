//
//  Solution02_MainThreadHitch.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution02_MainThreadHitchViewModel {
    var resultText: String = "—"
    var isBusy = false

    func computeTapped() {
        isBusy = true
        Task {
            let value = await computeOffMain()
            await MainActor.run {
                resultText = "Sum = \(value)"
                isBusy = false
            }
        }
    }

    @concurrent
    private func computeOffMain() async -> Int {
        Self.heavySum()
    }

    nonisolated private static func heavySum() -> Int {
        (0..<12_000_000).reduce(0, +)
    }
}

struct Solution02_MainThreadHitchView: View {
    @State private var viewModel = Solution02_MainThreadHitchViewModel()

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

#Preview("Solution 02") {
    Solution02_MainThreadHitchView()
}
