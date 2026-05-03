//
//  Solution07_ParallelStorm.swift
//  ConcurrencyTraining
//
//  Caps parallelism: batches of 4 `unitOfWork` at a time.
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution07_ParallelStormViewModel {
    var done = 0

    func launchStorm() async {
        done = 0
        let total = 64
        let width = 4
        var completed = 0
        for batchStart in stride(from: 0, to: total, by: width) {
            let end = min(batchStart + width, total)
            await withTaskGroup(of: Void.self) { group in
                for _ in batchStart..<end {
                    group.addTask {
                        await Self.unitOfWork()
                    }
                }
            }
            completed = end
            done = completed
        }
    }

    nonisolated private static func unitOfWork() async {
        try? await Task.sleep(for: .milliseconds(80))
    }
}

struct Solution07_ParallelStormView: View {
    @State private var viewModel = Solution07_ParallelStormViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Completed: \(viewModel.done) / 64")
            Button("Launch storm (bounded)") {
                Task { await viewModel.launchStorm() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Solution 07") {
    Solution07_ParallelStormView()
}
