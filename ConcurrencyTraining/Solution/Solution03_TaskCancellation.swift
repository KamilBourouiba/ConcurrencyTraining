//
//  Solution03_TaskCancellation.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution03_TaskCancellationViewModel {
    var query: String = ""
    var resultsSummary: String = "—"

    @ObservationIgnored
    private let taskHandle = TaskVoidHandle()

    func queryChanged(_ newValue: String) {
        query = newValue
        taskHandle.replace(
            with: Task { @MainActor [weak self, newValue] in
                try? await Task.sleep(for: .milliseconds(350))
                guard let self, !Task.isCancelled else { return }
                let fake = await Self.fakeSearch(for: newValue)
                guard !Task.isCancelled else { return }
                self.resultsSummary = fake
            }
        )
    }

    nonisolated private static func fakeSearch(for q: String) async -> String {
        try? await Task.sleep(for: .milliseconds(200))
        return "Results for \"\(q)\""
    }

    deinit {
        taskHandle.cancel()
    }
}

struct Solution03_TaskCancellationView: View {
    @State private var viewModel = Solution03_TaskCancellationViewModel()

    var body: some View {
        Form {
            TextField("Search", text: $viewModel.query)
                .onChange(of: viewModel.query) { _, new in
                    viewModel.queryChanged(new)
                }
            Text(viewModel.resultsSummary)
                .font(.footnote)
        }
    }
}

#Preview("Solution 03") {
    Solution03_TaskCancellationView()
}
