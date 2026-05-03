//
//  Solution04_TaskLifetime.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution04_TaskLifetimeViewModel {
    var tickCount = 0
}

struct Solution04_TaskLifetimeView: View {
    @State private var viewModel = Solution04_TaskLifetimeViewModel()
    @State private var showPanel = true

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Show panel", isOn: $showPanel)
            Text("Ticks: \(viewModel.tickCount)")
                .font(.title3.monospaced())

            Group {
                if showPanel {
                    Text("Panel active")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.thinMaterial)
                        .task {
                            while !Task.isCancelled {
                                try? await Task.sleep(for: .milliseconds(500))
                                viewModel.tickCount += 1
                            }
                        }
                }
            }
        }
        .padding()
    }
}

#Preview("Solution 04") {
    Solution04_TaskLifetimeView()
}
