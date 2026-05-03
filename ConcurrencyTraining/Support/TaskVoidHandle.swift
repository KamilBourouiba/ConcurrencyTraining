//
//  TaskVoidHandle.swift
//  ConcurrencyTraining
//
//  Shared, cancellable storage for `Task<Void, Never>?`.
//  Lives in its own file with `nonisolated final class` (Swift 6.1+) so `task` is not default-`@MainActor`
//  when the app target uses default MainActor isolation.
//

import Foundation

nonisolated final class TaskVoidHandle: @unchecked Sendable {
    private var task: Task<Void, Never>?
    private let lock = NSLock()

    func cancel() {
        lock.lock()
        task?.cancel()
        task = nil
        lock.unlock()
    }

    func replace(with new: Task<Void, Never>?) {
        lock.lock()
        task?.cancel()
        task = new
        lock.unlock()
    }
}
