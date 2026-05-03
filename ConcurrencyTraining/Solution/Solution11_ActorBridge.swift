//
//  Solution11_ActorBridge.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

private actor ScoreStore {
    private var score = 0
    func bump() { score += 1 }
    func current() -> Int { score }
}

@MainActor
@Observable
final class Solution11_ActorBridgeViewModel {
    private let store = ScoreStore()
    var displayed: Int = 0

    func tapPlus() {
        Task {
            await store.bump()
            displayed = await store.current()
        }
    }
}

struct Solution11_ActorBridgeView: View {
    @State private var viewModel = Solution11_ActorBridgeViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Displayed: \(viewModel.displayed)")
                .font(.title2.monospaced())
            Button("+1") {
                viewModel.tapPlus()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Solution 11") {
    Solution11_ActorBridgeView()
}
