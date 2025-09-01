//
//  ConfigUtil.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/28.
//

import FirebaseRemoteConfig
import Foundation

@Observable
final class ConfigUtil {
    private let remoteConfig: RemoteConfig

    private enum Key: String {
        case maintainance
    }

    // シングルトンパターン
    // initをprivateにすることで好き勝手にインスタンスを生成できないようにする
    private init() {
        // 初期設定
        self.remoteConfig = RemoteConfig.remoteConfig()
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0
        self.remoteConfig.configSettings = settings

        isMaintenance = self.remoteConfig[Key.maintainance.rawValue].boolValue

        remoteConfig.addOnConfigUpdateListener { configUpdate, error in
            if let error {
                print("Error listening for config updates: \(error)")
                return
            }
            guard let configUpdate else {
                print("Error listening for config updates: No update")
                return
            }

            print("Updated keys: \(configUpdate.updatedKeys)")

            self.remoteConfig.activate { changed, error in
                if let error {
                    print(error)
                    return
                }
                Task { @MainActor in
                    if configUpdate.updatedKeys.contains(Key.maintainance.rawValue) {
                        let newValue = self.remoteConfig[Key.maintainance.rawValue].boolValue
                        self.isMaintenance = newValue
                    }
                }
            }
        }
    }

    // シングルトンパターン
    // 生成したインスタンスをstaticで公開する
    static let shared = ConfigUtil()

    private(set) var isMaintenance: Bool = false
}
