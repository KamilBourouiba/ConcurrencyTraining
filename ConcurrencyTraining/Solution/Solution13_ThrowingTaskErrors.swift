//
//  Solution13_ThrowingTaskErrors.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

private enum SampleError: Error {
    case failed
}

@MainActor
@Observable
final class Solution13_ThrowingTaskErrorsViewModel {
    var lastError: String?
    var status: String = "Ready"

    func runRiskyWork() {
        lastError = nil
        status = "Running…"
        Task {
            do {
                try await Self.risky()
                status = "Done"
            } catch {
                status = "Failed"
                lastError = error.localizedDescription
            }
        }
    }

    nonisolated private static func risky() async throws {
        try await Task.sleep(for: .milliseconds(400))
        throw SampleError.failed
    }
}

struct Solution13_ThrowingTaskErrorsView: View {
    @State private var viewModel = Solution13_ThrowingTaskErrorsViewModel()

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

#Preview("Solution 13") {
    Solution13_ThrowingTaskErrorsView()
}
