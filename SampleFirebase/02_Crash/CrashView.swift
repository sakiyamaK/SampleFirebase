//
//  CrashView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/28.
//

import SwiftUI

struct CrashView: View {
    var body: some View {
        VStack {
            Button {
                fatalError()
            } label: {
                Text("Crash")
            }

        }
        .padding()
    }
}
