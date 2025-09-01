//
//  AnalyticsUtil.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/28.
//

import Firebase
import FirebaseAnalytics
import Foundation

/*
 アナリティクスの仕組みはアプリ開発でほぼ必須で使う
 だからってFirebaseを使うとは限らないし使い続けるとは限らない
 サービス閉鎖するかもしれない
 もっと良いログ収集サービスに乗り換えるかもしれない
 そのためFirebaseを使っていることをView側から隠蔽して「アナリティクスを収集するクラス」を用意しておいた方がいい
 中身のアナリティクスのサービスが変わっても収集するログの内容は変わることは少ない
 */
final class AnalyticsUtil {
    static func send(event: String, paramters: [String: Any]? = nil) {
        Analytics.logEvent(event, parameters: paramters)
    }
}
