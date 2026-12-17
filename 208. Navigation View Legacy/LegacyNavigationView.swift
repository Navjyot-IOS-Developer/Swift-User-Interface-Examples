//
//  LegacyNavigationView.swift
//  208. Navigation View Legacy
//
//  Created by Nav on 17/12/26.
//

import SwiftUI

// A wrapper that uses the new container when it can, and the old one when it must.
struct AdaptiveNavigation<Content: View>: View {
  @ViewBuilder let content: Content

  var body: some View {
    if #available(iOS 16, *) {
      NavigationStack { content }                           // iOS 16 and newer
    } else {
      NavigationView { content }                            // iOS 15 and older
        .navigationViewStyle(.stack)                      // one column on iPad too
    }
  }
}

struct LegacyNavigationView: View {
  var body: some View {
    AdaptiveNavigation {
      List {
        NavigationLink("Open detail") { Text("Detail screen") }
      }
      .navigationTitle("Legacy")
    }
  }
}

#Preview { LegacyNavigationView() }

// Output: a list with one row "Open detail". It works the same on every iOS version,
// because the wrapper picks the right container.
