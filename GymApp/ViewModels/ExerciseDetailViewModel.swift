import Foundation
import Observation

@MainActor
@Observable
final class ExerciseDetailViewModel {
    private let service = RoutineService()
    private(set) var isSaved = false
    private(set) var isSaving = false
    private(set) var errorMessage: String?

    func checkSaved(_ exercise: Exercise) async {
        do {
            isSaved = try await service.contains(exercise.id)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func add(_ exercise: Exercise) async {
        guard !isSaved, !isSaving else { return }
        isSaving = true
        defer { isSaving = false }
        do {
            try await service.add(exercise)
            isSaved = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
