//
//  AuthView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/28.
//


import SwiftUI

struct AuthView: View {

    @State private var email = ""
    @State private var password = ""
    private var isSignInDisabled: Bool { email.isEmpty || password.isEmpty }

    @State private var error: Error?
    private var isShowingErrorAlert: Binding<Bool> {
        Binding(
            get: { error != nil },
            set: { _ in  }
        )
    }
    @State private var isLoading: Bool = false

    var body: some View {
        ZStack {
            if let user = AuthUtil.shared.user {
                loggedInView(user: user)
            } else {
                loggedOutView()
            }

            if isLoading {
                LoadingView()
            }
        }
    }
}

// MARK: - private
private extension AuthView {

    func loggedInView(user: ServiceUser) -> some View {
        VStack(spacing: 32) {

            Text("ログインしました")
                .font(.largeTitle)

            VStack {
                Text(user.id)
                Text(user.name ?? "No name")
                Text(user.email ?? "No email")
            }
            .padding()
            .background(Color(.systemBackground))
            .clipShape(.buttonBorder)
            .shadow(radius: 5)

            Button("Sign out") {
                Task { @MainActor in
                    do {
                        try AuthUtil.shared.signOut()
                    } catch let e {
                        error = e
                    }
                }
            }
        }
    }

    func loggedOutView() -> some View {
        VStack(spacing: 26) {

            Text("ようこそ")
                .font(.largeTitle)

            VStack {
                VStack {
                    TextField("メールアドレス", text: $email)
                        .keyboardType(.emailAddress)
                        .textContentType(.emailAddress)
                        .autocapitalization(.none)
                        .textFieldStyle(.roundedBorder)

                    SecureField("パスワード", text: $password)
                        .textContentType(.password)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()

                HStack {
                    Spacer()

                    Button("アカウント作成") {
                        Task { @MainActor in
                            // defererはこのコードブロックを抜ける時に必ず最後に呼ばれる
                            defer {
                                isLoading = false
                            }
                            do {
                                isLoading = true
                                try await AuthUtil.shared.createUser(email: email, password: password)
                            } catch let e {
                                error = e
                            }
                        }
                    }

                    Spacer()

                    Button("ログイン") {
                        Task { @MainActor in
                            // defererはこのコードブロックを抜ける時に必ず最後に呼ばれる
                            defer {
                                isLoading = false
                            }
                            do {
                                isLoading = true
                                try await AuthUtil.shared.signIn(email: email, password: password)
                            } catch let e {
                                error = e
                            }
                        }
                    }

                    Spacer()
                }
                .disabled(isSignInDisabled)
            }

            Divider()

            Button("Sign in Anonymous user") {
                Task { @MainActor in
                    // defererはこのコードブロックを抜ける時に必ず最後に呼ばれる
                    defer {
                        isLoading = false
                    }
                    do {
                        isLoading = true
                        try await AuthUtil.shared.signInAnonymously()
                    } catch let e {
                        error = e
                    }
                }
            }

            Button("Sign in with Google") {
                Task { @MainActor in
                    // defererはこのコードブロックを抜ける時に必ず最後に呼ばれる
                    defer {
                        isLoading = false
                    }
                    do {
                        isLoading = true
                        try await AuthUtil.shared.signInWithGoogle()
                    } catch let e {
                        error = e
                    }
                }
            }
        }
        .alert("エラー", isPresented: isShowingErrorAlert) {
            Button("OK") {}
        } message: {
            Text(error?.localizedDescription ?? "不明なエラーが発生しました。")
        }
    }
}

#Preview {
    AuthView()
}
