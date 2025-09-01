//
//  RemoteConfigView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/28.
//

import SwiftUI
import FirebaseRemoteConfig

struct RemoteConfigView: View {

    @State private var config: ConfigUtil = ConfigUtil.shared

    var body: some View {
        ZStack {
            (config.isMaintenance ? Color.red : Color.green)
                .ignoresSafeArea()
            VStack {
                if config.isMaintenance {
                    Text("メンテナンス中だよ！！")
                } else {
                    Text("サービス稼働中だよ！！")
                }
            }
        }
    }
}
