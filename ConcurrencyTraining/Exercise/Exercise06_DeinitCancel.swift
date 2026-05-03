//
//  Exercise06_DeinitCancel.swift
//  ConcurrencyTraining
//
//  Goal: explicitly cancel a stored Task in `deinit` (cooperative cancellation).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise06_DeinitCancelChildModel {
    var pulse = 0
    // EXERCISE: store the `Task` here and cancel it in `deinit`.

    func start() {
        Task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(300))
                pulse += 1
            }
        }
    }

    deinit {
        // TODO: cancel the loop.
    }
}

struct Exercise06_DeinitCancelChildView: View {
    @State private var model = Exercise06_DeinitCancelChildModel()

    var body: some View {
        VStack(spacing: 12) {
            Text("Pulses: \(model.pulse)")
            Text("This counter should stop when you leave the screen.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .onAppear { model.start() }
    }
}

struct Exercise06_DeinitCancelView: View {
    @State private var showChild = true

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Show child view", isOn: $showChild)
            if showChild {
                Exercise06_DeinitCancelChildView()
            }
        }
        .padding()
    }
}

#Preview("Exercise 06") {
    Exercise06_DeinitCancelView()
}

// HINTS:
// - Notion §13: a Task is not automatically cancelled in `deinit`.
// - What if `pulse` keeps changing after the view disappears?
