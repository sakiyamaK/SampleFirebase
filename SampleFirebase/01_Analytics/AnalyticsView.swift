//
//  AnaliticsView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/28.
//

import SwiftUI
import FirebaseCore
import FirebaseAnalytics

struct AnalyticsView: View {
    var body: some View {
        VStack {
            Button {
                AnalyticsUtil.send(event: "Tap", paramters: ["button": "hogeeeee"])
            } label: {
                Text("Event Logging")
            }

        }
        .padding()
        .onAppear {
            AnalyticsUtil.send(event: "Home", paramters: ["parameter1": "hoge"])
        }
    }
}

// プレビューではアナリティクスを送れない？
#Preview {
    FirebaseApp.configure()
    return AnalyticsView()
}
