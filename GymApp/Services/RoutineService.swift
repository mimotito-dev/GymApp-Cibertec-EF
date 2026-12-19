import Foundation
import FirebaseFirestore

final class RoutineService {
    private let database = Firestore.firestore()
    private var listener: ListenerRegistration?
    private let collection = "routine"

    func add(_ exercise: Exercise) async throws {
        let existing = try await database.collection(collection)
            .whereField("exerciseId", isEqualTo: exercise.id)
            .getDocuments()

        guard existing.documents.isEmpty else { return }

        let item = RoutineItem(
            exerciseId: exercise.id,
            name: exercise.name,
            category: exercise.category,
            imageURL: exercise.imageURL?.absoluteString,
            addedAt: Date()
        )
        try database.collection(collection).addDocument(from: item)
    }

    func contains(_ exerciseId: Int) async throws -> Bool {
        let result = try await database.collection(collection)
            .whereField("exerciseId", isEqualTo: exerciseId)
            .limit(to: 1)
            .getDocuments()
        return !result.documents.isEmpty
    }

    func listen(_ completion: @escaping (Result<[RoutineItem], Error>) -> Void) {
        listener?.remove()
        listener = database.collection(collection)
            .order(by: "addedAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error {
                    completion(.failure(error))
                    return
                }
                let items = snapshot?.documents.compactMap {
                    try? $0.data(as: RoutineItem.self)
                } ?? []
                completion(.success(items))
            }
    }

    func removeListener() {
        listener?.remove()
        listener = nil
    }
}
