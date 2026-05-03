//
//  Solution12_DisappearCancel.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution12_DisappearCancelChildModel {
    var tick: Int = 0

    @ObservationIgnored
    private let taskHandle = TaskVoidHandle()

    func onAppear() {
        taskHandle.replace(
            with: Task { @MainActor [weak self] in
                guard let self else { return }
                while !Task.isCancelled {
                    try? await Task.sleep(for: .milliseconds(250))
                    self.tick += 1
                }
            }
        )
    }

    func onDisappear() {
        taskHandle.cancel()
    }
}

struct Solution12_DisappearCancelChildView: View {
    @State private var model = Solution12_DisappearCancelChildModel()

    var body: some View {
        Text("Ticks: \(model.tick)")
            .font(.title3.monospaced())
            .onAppear { model.onAppear() }
            .onDisappear { model.onDisappear() }
    }
}

struct Solution12_DisappearCancelView: View {
    @State private var showChild = true

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Show ticking view", isOn: $showChild)
            if showChild {
                Solution12_DisappearCancelChildView()
            }
        }
        .padding()
    }
}

#Preview("Solution 12") {
    Solution12_DisappearCancelView()
}
