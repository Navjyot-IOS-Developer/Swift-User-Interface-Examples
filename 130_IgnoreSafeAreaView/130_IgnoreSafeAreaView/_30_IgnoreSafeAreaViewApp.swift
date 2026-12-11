//
//  _30_IgnoreSafeAreaViewApp.swift
//  130_IgnoreSafeAreaView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

@main
struct _30_IgnoreSafeAreaViewApp: App {
    var body: some Scene {
        WindowGroup {
            IgnoreSafeAreaView()
            IgnoreTopEdgeView()
        }
    }
}
