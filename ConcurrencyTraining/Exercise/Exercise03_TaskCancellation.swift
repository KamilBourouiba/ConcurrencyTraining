//
//  Exercise03_TaskCancellation.swift
//  ConcurrencyTraining
//
//  Goal: cancel the previous search when the text changes (debounce + cancel).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise03_TaskCancellationViewModel {
    var query: String = ""
    var resultsSummary: String = "—"

    // EXERCISE: keep a handle to the in-flight Task and cancel it when `query` changes.

    func queryChanged(_ newValue: String) {
        query = newValue
        Task {
            try? await Task.sleep(for: .milliseconds(350))
            let fake = await Self.fakeSearch(for: newValue)
            resultsSummary = fake
        }
    }

    nonisolated private static func fakeSearch(for q: String) async -> String {
        try? await Task.sleep(for: .milliseconds(200))
        return "Results for \"\(q)\""
    }
}

struct Exercise03_TaskCancellationView: View {
    @State private var viewModel = Exercise03_TaskCancellationViewModel()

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

#Preview("Exercise 03") {
    Exercise03_TaskCancellationView()
}

// HINTS:
// - Notion §6: store the `Task`, call `cancel()`, then check `Task.isCancelled`.
// - Why do older requests still overwrite `resultsSummary`?
