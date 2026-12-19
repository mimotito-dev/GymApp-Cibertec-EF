import Foundation
import Observation

@MainActor
@Observable
final class ExercisesViewModel {
    enum State {
        case loading
        case error(String)
        case loaded([Exercise])
    }

    private(set) var state: State = .loading
    var selectedCategory: ExerciseCategory = .chest
    private let service = ExerciseAPIService()

    func loadExercises() async {
        state = .loading
        do {
            let exercises = try await service.fetchExercises(category: selectedCategory)
            state = .loaded(exercises)
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func changeCategory(_ category: ExerciseCategory) async {
        guard selectedCategory != category else { return }
        selectedCategory = category
        await loadExercises()
    }

    func retry() async {
        await loadExercises()
    }
}
