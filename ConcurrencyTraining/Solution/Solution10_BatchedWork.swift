//
//  Solution10_BatchedWork.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution10_BatchedWorkViewModel {
    var finished: Int = 0
    private let totalJobs = 72
    private let batchWidth = 8

    func runAll() async {
        finished = 0
        for batchStart in stride(from: 0, to: totalJobs, by: batchWidth) {
            let end = min(batchStart + batchWidth, totalJobs)
            await withTaskGroup(of: Void.self) { group in
                for _ in batchStart..<end {
                    group.addTask { @MainActor [weak self] in
                        guard let self else { return }
                        await Self.oneJob()
                        self.finished += 1
                    }
                }
            }
        }
    }

    nonisolated private static func oneJob() async {
        try? await Task.sleep(for: .milliseconds(40))
    }
}

struct Solution10_BatchedWorkView: View {
    @State private var viewModel = Solution10_BatchedWorkViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Finished: \(viewModel.finished) / 72")
            Button("Process all jobs") {
                Task { await viewModel.runAll() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Solution 10") {
    Solution10_BatchedWorkView()
}
