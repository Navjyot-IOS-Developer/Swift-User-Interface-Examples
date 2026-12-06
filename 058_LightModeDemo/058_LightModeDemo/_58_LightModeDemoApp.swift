//
//  _58_LightModeDemoApp.swift
//  058_LightModeDemo
//
//  Created by Nav on 06/12/26.
//

import SwiftUI

@main
struct _58_LightModeDemoApp: App {
    var body: some Scene {
        WindowGroup {
          LightModeDemo().preferredColorScheme(.light)
          LightModeDemo().preferredColorScheme(.dark)
        }
    }
}
