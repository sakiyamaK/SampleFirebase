//
//  StorageView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/09/01.
//

import SwiftUI
import PhotosUI

struct StorageView: View {

    @State private var selectedPhoto: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    @State private var uploadedURL: URL?

    @State private var isLoading: Bool = false
    @State private var error: Error?
    private var isShowingErrorAlert: Binding<Bool> {
        Binding(
            get: { error != nil },
            set: { _ in  }
        )
    }

    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                Text("Storage")
                    .font(.largeTitle)

                if let selectedImage {
                    Image(uiImage: selectedImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .clipShape(.buttonBorder)
                        .shadow(radius: 5)
                } else {
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 200, height: 200)
                        .overlay {
                            Image(systemName: "photo")
                                .font(.largeTitle)
                                .foregroundStyle(.gray)
                        }
                        .clipShape(.buttonBorder)
                }

                PhotosPicker(selection: $selectedPhoto, matching: .images) {
                    Text("画像を選択")
                }

                Button("アップロード") {
                    Task { @MainActor in
                        defer {
                            isLoading = false
                        }
                        do {
                            isLoading = true
                            guard let selectedImage else { return }
                            uploadedURL = try await StorageUtil.shared.upload(image: selectedImage)
                        } catch let e {
                            error = e
                        }
                    }
                }
                .disabled(selectedImage == nil)

                Divider()

                if let uploadedURL {
                    Text("アップロードした画像")
                    AsyncImage(url: uploadedURL) {
                        $0.resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                            .clipShape(.buttonBorder)
                            .shadow(radius: 5)
                    } placeholder: {
                        ProgressView()
                    }
                } else {
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 200, height: 200)
                        .overlay {
                            Text("アップロード後に\nここに画像が表示されます")
                                .foregroundStyle(.gray)
                                .multilineTextAlignment(.center)
                        }
                        .clipShape(.buttonBorder)
                }

                Spacer()
            }
            .padding()
            .onChange(of: selectedPhoto) { _, newValue in
                Task {
                    do {
                        if let data = try await newValue?.loadTransferable(type: Data.self) {
                            selectedImage = UIImage(data: data)
                        }
                    } catch let e {
                        error = e
                    }
                }
            }
            .alert("エラー", isPresented: isShowingErrorAlert) {
                Button("OK") {}
            } message: {
                Text(error?.localizedDescription ?? "不明なエラーが発生しました。")
            }

            if isLoading {
                LoadingView()
            }
        }
    }
}

#Preview {
    StorageView()
}
