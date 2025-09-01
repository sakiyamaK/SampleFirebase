//
//  LoadingView.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/09/01.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            // 半透明の背景
            Color.black.opacity(0.4)
                .ignoresSafeArea()

            // ローディングインジケータ
            ProgressView()
                .progressViewStyle(.circular)
                .tint(.white)
                .scaleEffect(2.0)
        }
    }
}
