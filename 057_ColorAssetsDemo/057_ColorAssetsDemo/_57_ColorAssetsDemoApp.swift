//
//  _57_ColorAssetsDemoApp.swift
//  057_ColorAssetsDemo
//
//  Created by Nav on 06/12/26.
//

import SwiftUI

@main
struct _57_ColorAssetsDemoApp: App {
    var body: some Scene {
        WindowGroup {
          ColorAssetsDemo().preferredColorScheme(.light)
          ColorAssetsDemo().preferredColorScheme(.dark)
        }
    }
}
