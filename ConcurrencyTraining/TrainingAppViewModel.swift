//
//  TrainingAppViewModel.swift
//  ConcurrencyTraining
//
//  MVVM: training app state (solution mode toggle).
//

import Observation

@Observable
@MainActor
final class TrainingAppViewModel {
    /// When true, shows implementations from the `Solution/` folder.
    var showSolution: Bool = false

    var sortedExercises: [ExerciseID] {
        ExerciseID.allCases.sorted { $0.level < $1.level }
    }
}
