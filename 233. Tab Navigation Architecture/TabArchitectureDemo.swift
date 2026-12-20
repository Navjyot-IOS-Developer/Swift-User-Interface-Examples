//
//  TabArchitectureDemo.swift
//  233. Tab Navigation Architecture
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct TabArchitectureDemo: View {
  var body: some View {
    TabView {
      NavigationStack {                                         // Home has its OWN stack
        List(1...5, id: \.self) { number in
          NavigationLink("Home item \(number)", value: number)
        }
        .navigationTitle("Home")
        .navigationDestination(for: Int.self) { number in
          Text("Home detail \(number)").font(.title)
        }
      }
      .tabItem { Label("Home", systemImage: "house") }

      NavigationStack {                                         // Search has its OWN stack
        List(1...5, id: \.self) { number in
          NavigationLink("Result \(number)", value: number)
        }
        .navigationTitle("Search")
        .navigationDestination(for: Int.self) { number in
          Text("Result detail \(number)").font(.title)
        }
      }
      .tabItem { Label("Search", systemImage: "magnifyingglass") }
    }
  }
}

#Preview { TabArchitectureDemo() }

// Output: a tab bar with Home and Search.
//   In Home, open "Home item 3": the detail screen slides in, and the tab bar stays visible.
//   Switch to Search, then back to Home: you are still on "Home detail 3".
//   Each tab remembers its own place.
