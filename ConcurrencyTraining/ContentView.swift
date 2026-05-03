//
//  ContentView.swift
//  ConcurrencyTraining
//
//  UI entry point: MVVM shell to browse labs.
//

import SwiftUI

struct ContentView: View {
    @State private var trainingModel = TrainingAppViewModel()

    var body: some View {
        TrainingRootView(viewModel: trainingModel)
    }
}

#Preview {
    ContentView()
}
