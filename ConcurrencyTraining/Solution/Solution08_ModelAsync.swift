//
//  Solution08_ModelAsync.swift
//  ConcurrencyTraining
//

import Observation
import SwiftUI

@MainActor
@Observable
final class Solution08_ModelAsyncViewModel {
    var status: String = "Signed out"

    func signIn() async throws {
        status = "Signing in…"
        try await Task.sleep(for: .milliseconds(600))
        status = "Signed in"
    }
}

struct Solution08_ModelAsyncView: View {
    @State private var viewModel = Solution08_ModelAsyncViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text(viewModel.status)
                .font(.headline)
            Button("Sign in") {
                Task {
                    try? await viewModel.signIn()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview("Solution 08") {
    Solution08_ModelAsyncView()
}
