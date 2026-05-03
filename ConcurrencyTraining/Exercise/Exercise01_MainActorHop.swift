//
//  Exercise01_MainActorHop.swift
//  ConcurrencyTraining
//
//  Goal: after `Task.detached`, update UI state on the correct actor.
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise01_MainActorHopViewModel {
    var status: String = "Idle"

    /// EXERCISE: complete this method so `status` shows the simulated network message.
    func startLoad() {
        Task.detached { [weak self] in
            let message = await Exercise01_MainActorHopViewModel.simulateFetch()
            // TODO — publish `message` into `status` in a way that is safe for SwiftUI.
            _ = message
            _ = self
        }
    }

    nonisolated private static func simulateFetch() async -> String {
        try? await Task.sleep(for: .milliseconds(500))
        return "OK"
    }
}

struct Exercise01_MainActorHopView: View {
    @State private var viewModel = Exercise01_MainActorHopViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text(viewModel.status)
                .font(.title2.monospaced())
            Button("Load") {
                viewModel.status = "Loading…"
                viewModel.startLoad()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Exercise 01") {
    Exercise01_MainActorHopView()
}

// HINTS (not a full spoiler):
// - Re-read the Notion markdown section “Task { @MainActor } vs await MainActor.run”.
// - `Task.detached` is not on the MainActor: you cannot touch `status` directly from there.
// - Look up `MainActor.run` or a `@MainActor` method on the model to “hop” to the right place.
