//
//  AddModalView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/31.
//

import SwiftUI

struct AddModelView: View {

    @Environment(\.dismiss) var dismiss

    var onSave: (DummyModel) -> Void

    // フォームの入力値を保持するState変数
    @State private var newModel: DummyModel = .init(text: "", count: 0, boolean: false)

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("モデル情報")) {
                    TextField("Text", text: $newModel.text)
                    Stepper("Count: \(newModel.count)", value: $newModel.count, in: 0...100)
                    Toggle("Boolean", isOn: $newModel.boolean)
                }
            }
            .navigationTitle("モデルを追加")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // キャンセルボタン
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("キャンセル") {
                        dismiss() // モーダルを閉じる
                    }
                }
                // 保存ボタン
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("保存") {
                        onSave(newModel)
                        dismiss()
                    }
                    .disabled(newModel.text.isEmpty)
                }
            }
        }
    }
}
