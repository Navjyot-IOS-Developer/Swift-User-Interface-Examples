//
//  _42_ArticleCardApp.swift
//  042_ArticleCard
//
//  Created by Nav on 04/12/26.
//

import SwiftUI

@main
struct _42_ArticleCardApp: App {
    var body: some Scene {
        WindowGroup {
          ArticleCard()
          ArticleCard().environment(\.dynamicTypeSize, .xxxLarge)
        }
    }
}
