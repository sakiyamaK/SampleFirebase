//
//  DatabaseUtil.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/31.
//

import FirebaseFirestore

@Observable
final class DatabaseUtil {

    private let collectionName = "dummies"
    private let db = Firestore.firestore()

    private init() {
    }

    static let shared = DatabaseUtil()

    func set(model: DummyModel) throws {
        try db.collection(collectionName).document(model.firestoreID).setData(from: model)
    }

    // 1回だけ取得するパターン
    func readModels() async throws -> [DummyModel] {
        let querySnapshot = try await db.collection(collectionName).getDocuments()
        let dummyModels = querySnapshot.documents.compactMap { document in
            try? document.data(as: DummyModel.self)
        }

        return dummyModels
    }

    // サーバーの状態を監視して、サーバ側で更新がある度にmodelsが更新される
    private var listener: ListenerRegistration?
    var models: [DummyModel] = []
    private(set) var error: Error?
    func readModels() {
        self.listener = nil
        self.error = nil
        self.listener = db.collection(collectionName).addSnapshotListener { querySnapshot, error in

                if let error {
                    self.error = error
                    return
                }

                guard let querySnapshot else {
                    self.error = AuthError.failedSnapshot
                    return
                }

                self.models = querySnapshot.documents.compactMap { document in
                    try? document.data(as: DummyModel.self)
                }
            }
    }

}

private enum AuthError: Error {
    case failedSnapshot

    var localizedDescription: String {
        switch self {
        case .failedSnapshot:
            return "スナップショットの取得に失敗しました"
        }
    }
}