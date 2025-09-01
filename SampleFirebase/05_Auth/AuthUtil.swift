//
//  AuthUtil.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/28.
//

import FirebaseAuth
import Foundation
import GoogleSignIn
import FirebaseCore

@Observable
final class AuthUtil {

    private(set) var user: ServiceUser?

    private let auth: Auth = Auth.auth()

    private init() {
    }

    static let shared = AuthUtil()

    func createUser(email: String, password: String) async throws {
        let authResult = try await auth.createUser(withEmail: email, password: password)
        self.user = authResult.user.serviceUser
    }

    func signIn(email: String, password: String) async throws {
        let authResult = try await auth.signIn(withEmail: email, password: password)
        self.user = authResult.user.serviceUser
    }

    func signInAnonymously() async throws {
        let authResult = try await auth.signInAnonymously()
        self.user = authResult.user.serviceUser
    }

    func signInWithGoogle() async throws {


        guard
            let app = FirebaseApp.app(),
            let clientID = app.options.clientID else {
            throw AuthError.notFoundClientId
        }
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config

        // SwiftUI以前のフレームワークであるUIKit用にしか作られていないためViewControllerを呼び出す必要がある
        guard let windowScene = await UIApplication.shared.connectedScenes.first as? UIWindowScene,
                let rootViewController = await windowScene.windows.first?.rootViewController
        else {
            throw AuthError.notFoundVC
        }

        let gidGoogleUser = try await GIDSignIn.sharedInstance.signIn(withPresenting: rootViewController)

        guard let idToken = gidGoogleUser.user.idToken?.tokenString else {
            throw AuthError.notFoundIdToken
        }

        let accessToken = gidGoogleUser.user.accessToken.tokenString

        let credential = GoogleAuthProvider.credential(withIDToken: idToken,
                                                         accessToken: accessToken)

        let authResult = try await auth.signIn(with: credential)
        self.user = authResult.user.serviceUser
    }

    func signOut() throws {
        try auth.signOut()
        self.user = nil
    }

    func credential(email: String, password: String) async throws {
        guard let authUser = auth.currentUser else {
            throw AuthError.notLogin
        }
        let credential = EmailAuthProvider.credential(withEmail: email, password: password)
        try await authUser.link(with: credential)
        self.user = authUser.serviceUser
    }
}

extension FirebaseAuth.User {
    var serviceUser: ServiceUser {
        .init(
            id: self.uid,
            name: self.displayName,
            email: self.email
        )
    }
}

private enum AuthError: Error {
    case notLogin, notFoundIdToken, notFoundVC, notFoundClientId
    var localizedDescription: String {
        switch self {
        case .notLogin:
            return "まだログインしていません"
        case .notFoundIdToken:
            return "ID tokenが見つかりません"
        case .notFoundVC:
            return "ログイン処理の途中でエラーが発生しました"
        case .notFoundClientId:
            return "clientIdが見つかりません"
        }
    }
}
