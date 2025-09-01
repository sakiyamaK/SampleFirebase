
//
//  StorageUtil.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/09/01.
//

import UIKit
import FirebaseStorage

@Observable
final class StorageUtil {

    private let storage = Storage.storage()

    private init() {
    }

    static let shared = StorageUtil()

    func upload(image: UIImage, path: String? = nil) async throws -> URL {
        let storageRef = storage.reference()

        let path = path ?? "images/\(UUID().uuidString).jpg"
        let imageRef = storageRef.child(path)

        guard let data = image.jpegData(compressionQuality: 0.8) else {
            throw StorageError.failedToConvertData
        }

        let _ = try await imageRef.putDataAsync(data)
        let downloadURL = try await imageRef.downloadURL()
        return downloadURL
    }
}

private enum StorageError: Error {
    case failedToConvertData

    var localizedDescription: String {
        switch self {
        case .failedToConvertData:
            return "データの変換に失敗しました"
        }
    }
}
