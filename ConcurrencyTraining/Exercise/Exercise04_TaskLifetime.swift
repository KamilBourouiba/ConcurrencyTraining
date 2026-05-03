//
//  Exercise04_TaskLifetime.swift
//  ConcurrencyTraining
//
//  Goal: understand when SwiftUI cancels a `.task` (`if` branch lifetime).
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Exercise04_TaskLifetimeViewModel {
    var tickCount = 0
}

struct Exercise04_TaskLifetimeView: View {
    @State private var viewModel = Exercise04_TaskLifetimeViewModel()
    @State private var showPanel = true

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Show panel", isOn: $showPanel)
            Text("Ticks: \(viewModel.tickCount)")
                .font(.title3.monospaced())

            // EXERCISE: move `.task` so ticks stop when the panel disappears
            // (expected after the fix). Right now the counter keeps going…
            Group {
                if showPanel {
                    Text("Panel active")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.thinMaterial)
                }
            }
        }
        .padding()
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(500))
                viewModel.tickCount += 1
            }
        }
    }
}

#Preview("Exercise 04") {
    Exercise04_TaskLifetimeView()
}

// HINTS:
// - Notion §9: `.task` is tied to the lifetime of the *view* it is attached to.
// - What if the parent stays mounted while the panel is removed from the `if`?
