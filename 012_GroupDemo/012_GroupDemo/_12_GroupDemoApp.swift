//
//  _12_GroupDemoApp.swift
//  012_GroupDemo
//
//  Created by Nav on 01/12/26.
//

import SwiftUI

@main
struct _12_GroupDemoApp: App {
    var body: some Scene {
        WindowGroup {
          GroupDemo(isLoggedIn: true)
        }
    }
}
