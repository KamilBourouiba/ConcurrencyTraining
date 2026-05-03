//
//  TrainingRootView.swift
//  ConcurrencyTraining
//
//  Root view: tap a lab row to push the screen and run your Exercise/ or Solution/ code.
//

import SwiftUI

struct TrainingRootView: View {
    @Bindable var viewModel: TrainingAppViewModel

    var body: some View {
        NavigationStack {
            List {
                Section("Labs (progressive)") {
                    ForEach(viewModel.sortedExercises) { exercise in
                        NavigationLink(value: exercise) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(exercise.title)
                                    .font(.headline)
                                Text(exercise.notionSection)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .navigationTitle("Concurrency")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    solutionToggle
                }
            }
            .navigationDestination(for: ExerciseID.self) { exercise in
                exercise.destination(showSolution: viewModel.showSolution)
                    .id("\(exercise.rawValue)-\(viewModel.showSolution)")
                    .navigationTitle(exercise.title)
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            solutionToggle
                        }
                    }
            }
        }
    }

    private var solutionToggle: some View {
        Toggle("Solution", isOn: $viewModel.showSolution)
    }
}

#Preview {
    TrainingRootView(viewModel: TrainingAppViewModel())
}
