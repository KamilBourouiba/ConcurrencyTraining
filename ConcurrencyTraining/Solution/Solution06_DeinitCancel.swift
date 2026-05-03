//
//  Solution06_DeinitCancel.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution06_DeinitCancelChildModel {
    var pulse = 0

    @ObservationIgnored
    private let taskHandle = TaskVoidHandle()

    func start() {
        taskHandle.cancel()
        taskHandle.replace(
            with: Task { @MainActor [weak self] in
                guard let self else { return }
                while !Task.isCancelled {
                    try? await Task.sleep(for: .milliseconds(300))
                    self.pulse += 1
                }
            }
        )
    }

    deinit {
        taskHandle.cancel()
    }
}

struct Solution06_DeinitCancelChildView: View {
    @State private var model = Solution06_DeinitCancelChildModel()

    var body: some View {
        VStack(spacing: 12) {
            Text("Pulses: \(model.pulse)")
            Text("This counter stops when you leave the screen.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .onAppear { model.start() }
    }
}

struct Solution06_DeinitCancelView: View {
    @State private var showChild = true

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Show child view", isOn: $showChild)
            if showChild {
                Solution06_DeinitCancelChildView()
            }
        }
        .padding()
    }
}

#Preview("Solution 06") {
    Solution06_DeinitCancelView()
}
