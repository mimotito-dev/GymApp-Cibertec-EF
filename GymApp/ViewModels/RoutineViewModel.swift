import Foundation
import Observation

@MainActor
@Observable
final class RoutineViewModel {
    private(set) var items: [RoutineItem] = []
    private(set) var errorMessage: String?
    private let service = RoutineService()

    func startListening() {
        service.listen { [weak self] result in
            Task { @MainActor in
                switch result {
                case .success(let items):
                    self?.items = items
                    self?.errorMessage = nil
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }

    func stopListening() {
        service.removeListener()
    }
}
