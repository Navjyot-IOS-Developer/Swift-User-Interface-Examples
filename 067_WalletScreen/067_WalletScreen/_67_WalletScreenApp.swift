//
//  _67_WalletScreenApp.swift
//  067_WalletScreen
//
//  Created by Nav on 07/12/26.
//

import SwiftUI

@main
struct _67_WalletScreenApp: App {
    var body: some Scene {
        WindowGroup {
            WalletScreen().preferredColorScheme(.light)
            WalletScreen().preferredColorScheme(.dark) 
        }
    }
}
