//
//  DatabaseView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/31.
//

import SwiftUI

struct DatabaseView: View {

    @State private var isLoading: Bool = false
    @State private var error: Error?
    private var errorMessage: String {
        DatabaseUtil.shared.error?.localizedDescription ?? error?.localizedDescription ??  "不明なエラーが発生しました。"
    }
    private var isShowingErrorAlert: Binding<Bool> {
        Binding(
            get: { DatabaseUtil.shared.error != nil || self.error != nil },
            set: { _ in  }
        )
    }

    @State private var isShowingAddView: Bool = false

    var body: some View {
        ZStack {
            List {
                ForEach(DatabaseUtil.shared.models) { model in
                    HStack {
                        Image(systemName: "doc.text.fill")
                            .foregroundColor(.accentColor)

                        VStack(alignment: .leading) {
                            Text(model.text)
                                .font(.headline)
                            Text("Count: \(model.count)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Toggle("Boolean", isOn: Binding(
                                get: { model.boolean },
                                set: { newValue in
                                    model.boolean = newValue
                                    do {
                                        try DatabaseUtil.shared.set(model: model)
                                    } catch let e {
                                        self.error = e
                                        model.boolean = !newValue
                                    }
                                }
                            ))
                        }
                    }
                    .padding(.vertical, 4)
                }
            }

            if isLoading {
                LoadingView()
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    isShowingAddView = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $isShowingAddView) {
            AddModelView { newModel in
                do {
                    try DatabaseUtil.shared.set(model: newModel)
                } catch let e {
                    self.error = e
                }
            }
        }
        .alert("エラー", isPresented: isShowingErrorAlert) {
            Button("OK") {
            }
        } message: {
            Text(errorMessage)
        }
        .onAppear() {
            DatabaseUtil.shared.readModels()
        }
    }
}

#Preview {
    NavigationView(content: {
        DatabaseView()
    })
}
