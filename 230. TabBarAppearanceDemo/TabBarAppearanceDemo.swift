//
//  TabBarAppearanceDemo.swift
//  230. TabBarAppearanceDemo
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct TabBarAppearanceDemo: View {
  var body: some View {
    TabView {
      List(1...30, id: \.self) { Text("Row \($0)") }
        .toolbarBackground(Color.indigo, for: .tabBar)          // the bar color
        .toolbarBackground(.visible, for: .tabBar)              // always show it (not see-through)
        .toolbarColorScheme(.dark, for: .tabBar)                // light icons and text
        .tabItem { Label("Home", systemImage: "house") }

      Text("Settings")
        .toolbarBackground(Color.indigo, for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
        .toolbarColorScheme(.dark, for: .tabBar)
        .tabItem { Label("Settings", systemImage: "gearshape") }
    }
    .tint(.yellow)                                                  // the selected icon color
  }
}

#Preview { TabBarAppearanceDemo() }

// Output: an indigo tab bar with white labels and a yellow selected tab.
// Scroll the list: the bar stays indigo.
