//
//  TabViewDemo.swift
//  226. Tab View
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct TabViewDemo: View {
  var body: some View {
    TabView {                                              // the container
      Text("Home screen")                                // tab 1
        .tabItem { Label("Home", systemImage: "house") }

      Text("Search screen")                              // tab 2
        .tabItem { Label("Search", systemImage: "magnifyingglass") }

      Text("Profile screen")                             // tab 3
        .tabItem { Label("Profile", systemImage: "person") }
    }
  }
}

#Preview { TabViewDemo() }

// Output: a screen that says "Home screen", and a tab bar at the bottom:
//   [ 🏠 Home ]   [ 🔍 Search ]   [ 👤 Profile ]
// Tap Search: the screen changes to "Search screen" and that icon turns blue.
