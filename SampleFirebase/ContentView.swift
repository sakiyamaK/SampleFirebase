//
//  ContentView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/28.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 26) {
                NavigationLink("Analytics") {
                    AnalyticsView()
                }
                NavigationLink("Crash") {
                    CrashView()
                }
                NavigationLink("RemoteConfig") {
                    RemoteConfigView()
                }
                NavigationLink("Analytics") {
                    AnalyticsView()
                }
                NavigationLink("Auth") {
                    AuthView()
                }
                NavigationLink("Database") {
                    DatabaseView()
                }
                NavigationLink("Storage") {
                    StorageView()
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
