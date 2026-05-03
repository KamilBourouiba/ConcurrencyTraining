//
//  Solution01_MainActorHop.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution01_MainActorHopViewModel {
    var status: String = "Idle"

    func startLoad() async {
        let message = await Self.simulateFetch()
        applyLoadedStatus(message)
    }

    /// Small helper so the async entry point does not touch `status` through a capture the checker mis-attributes.
    private func applyLoadedStatus(_ message: String) {
        status = message
    }

    nonisolated private static func simulateFetch() async -> String {
        try? await Task.sleep(for: .milliseconds(500))
        return "OK"
    }
}

struct Solution01_MainActorHopView: View {
    @State private var viewModel = Solution01_MainActorHopViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text(viewModel.status)
                .font(.title2.monospaced())
            Button("Load") {
                viewModel.status = "Loading…"
                Task { await viewModel.startLoad() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Solution 01") {
    Solution01_MainActorHopView()
}
