//
//  Exercise08_ModelAsync.swift
//  ConcurrencyTraining
//
//  Goal: keep async work in the model; keep the view thin (Notion §15).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise08_ModelAsyncViewModel {
    var status: String = "Signed out"

    // EXERCISE: add an async method that performs `simulateSignIn()` and updates `status`.
    // The view should call only that API from its button action.
}

struct Exercise08_ModelAsyncView: View {
    @State private var viewModel = Exercise08_ModelAsyncViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text(viewModel.status)
                .font(.headline)
            Button("Sign in") {
                Task {
                    try? await Task.sleep(for: .milliseconds(600))
                    viewModel.status = "Signed in"
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Exercise 08") {
    Exercise08_ModelAsyncView()
}

// HINTS:
// - Put `Task.sleep` + status changes inside `Exercise08_ModelAsyncViewModel` (e.g. `signIn() async`).
// - The button should only start a `Task` that awaits your model API, not embed the sign-in protocol itself.


// HINTS:
// - Move the `Task.sleep` + status change into the view model as something like `func signIn() async`.
// - The view should only `Task { await viewModel.signIn() }` (or use `.task` on a trigger), not embed the protocol of the sign-in.
