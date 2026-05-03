//
//  Exercise13_ThrowingTaskErrors.swift
//  ConcurrencyTraining
//
//  Goal: surface errors from async work instead of dropping them (Notion §14).
//

import Observation
import SwiftUI

private enum SampleError: Error {
    case failed
}

@MainActor
@Observable
final class Exercise13_ThrowingTaskErrorsViewModel {
    var lastError: String?
    var status: String = "Ready"

    func runRiskyWork() {
        lastError = nil
        status = "Running…"
        Task {
            try? await Self.risky()
            status = "Done"
        }
    }

    nonisolated private static func risky() async throws {
        try await Task.sleep(for: .milliseconds(400))
        throw SampleError.failed
    }
}

struct Exercise13_ThrowingTaskErrorsView: View {
    @State private var viewModel = Exercise13_ThrowingTaskErrorsViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(viewModel.status)
            if let err = viewModel.lastError {
                Text(err)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }
            Button("Run risky work") {
                viewModel.runRiskyWork()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Exercise 13") {
    Exercise13_ThrowingTaskErrorsView()
}

// HINTS:
// - `try?` hides failures: you never populate `lastError` and you may still set `status` to `"Done"`.
// - Prefer `do/try/catch` inside the task (or `try await` on a throwing `Task` handle’s `.value`).
