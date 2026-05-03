//
//  Solution09_TimeoutRace.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

private enum RaceResult: Sendable {
    case data(String)
    case timedOut
}

@MainActor
@Observable
final class Solution09_TimeoutRaceViewModel {
    var outcome: String = "—"

    func start() async {
        do {
            let result = try await Self.raceFetchAgainstTimeout()
            switch result {
            case .data(let s):
                outcome = s
            case .timedOut:
                outcome = "Timed out"
            }
        } catch {
            outcome = "Error"
        }
    }

    nonisolated private static func slowFetch() async -> String {
        try? await Task.sleep(for: .seconds(3))
        return "Data"
    }

    nonisolated private static func raceFetchAgainstTimeout() async throws -> RaceResult {
        try await withThrowingTaskGroup(of: RaceResult.self) { group in
            group.addTask { .data(await slowFetch()) }
            group.addTask {
                try await Task.sleep(for: .milliseconds(500))
                return .timedOut
            }
            let first = try await group.next()!
            group.cancelAll()
            return first
        }
    }
}

struct Solution09_TimeoutRaceView: View {
    @State private var viewModel = Solution09_TimeoutRaceViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text(viewModel.outcome)
                .font(.headline)
            Button("Start fetch") {
                Task { await viewModel.start() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Solution 09") {
    Solution09_TimeoutRaceView()
}
