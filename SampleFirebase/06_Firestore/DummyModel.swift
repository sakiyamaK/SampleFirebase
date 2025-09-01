//
//  DummyModel.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/31.
//

import Foundation
import SwiftData
import FirebaseFirestore

/*
 Firebase公式ドキュメントではこうなっている
 FirebaseはSwiftにObservableやModelの機能ができる前から
 同じような仕組みを取り入れたため機能がダブっている
 Firebaseの機能に寄せるべきか、Swift言語の標準機能に寄せるべきか
 プロジェクトごとで方針は決める
*/
struct FirebaseDummyModel: Codable {
  @DocumentID var id: String?
  var title: String
  var numberOfPages: Int
  var author: String
}

@Model
final class DummyModel: Codable {
    @Attribute(.unique) var firestoreID: String
    var text: String
    var count: Int
    var boolean: Bool

    init(text: String, count: Int, boolean: Bool) {
        self.firestoreID = UUID().uuidString
        self.text = text
        self.count = count
        self.boolean = boolean
    }

    enum CodingKeys: String, CodingKey {
        case firestoreID
        case text
        case count
        case boolean
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(firestoreID, forKey: .firestoreID)
        try container.encode(text, forKey: .text)
        try container.encode(count, forKey: .count)
        try container.encode(boolean, forKey: .boolean)
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.firestoreID = try container.decode(String.self, forKey: .firestoreID)
        self.text = try container.decode(String.self, forKey: .text)
        self.count = try container.decode(Int.self, forKey: .count)
        self.boolean = try container.decode(Bool.self, forKey: .boolean)
    }
}
