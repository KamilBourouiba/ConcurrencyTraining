//
//  Exercise12_DisappearCancel.swift
//  ConcurrencyTraining
//
//  Goal: cancel long-lived work when the view leaves (Notion §20).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise12_DisappearCancelChildModel {
    var tick: Int = 0

    func onAppear() {
        // EXERCISE: store this Task, and cancel it from `onDisappear` on the view (or equivalent).
        Task { @MainActor in
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(250))
                tick += 1
            }
        }
    }
}

struct Exercise12_DisappearCancelChildView: View {
    @State private var model = Exercise12_DisappearCancelChildModel()

    var body: some View {
        Text("Ticks: \(model.tick)")
            .font(.title3.monospaced())
            .onAppear { model.onAppear() }
    }
}

struct Exercise12_DisappearCancelView: View {
    @State private var showChild = true

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Show ticking view", isOn: $showChild)
            if showChild {
                Exercise12_DisappearCancelChildView()
            }
        }
        .padding()
    }
}

#Preview("Exercise 12") {
    Exercise12_DisappearCancelView()
}

// HINTS:
// - `.task` is cancelled when the view is removed; `onAppear` + unstructured `Task` is not.
// - Keep a `Task` handle you can `cancel()` when the child disappears (or reuse a small cancellable handle).
