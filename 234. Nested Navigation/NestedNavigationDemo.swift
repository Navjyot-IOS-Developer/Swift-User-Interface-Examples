//
//  NestedNavigationDemo.swift
//  234. Nested Navigation
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct NestedNavigationDemo: View {
  @State private var selection = 0
  @State private var homePath = NavigationPath()                      // the history of the Home tab

  var body: some View {
    // A binding that sees EVERY tap, even on the tab that is already open
    let tabBinding = Binding<Int>(
      get: { selection },
      set: { newValue in
        if newValue == selection && newValue == 0 {
          homePath = NavigationPath()                         // tapped Home again: back to its root
        }
        selection = newValue
      }
    )

    TabView(selection: tabBinding) {
      NavigationStack(path: $homePath) {
        VStack(spacing: 16) {
          Text("Home").font(.largeTitle)
          Button("Go deeper") { homePath.append(1) }
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Home")
        .navigationDestination(for: Int.self) { level in
          VStack(spacing: 16) {
            Text("Level \(level)").font(.largeTitle)
            Button("Go deeper") { homePath.append(level + 1) }
          }
          .navigationTitle("Level \(level)")
        }
      }
      .tabItem { Label("Home", systemImage: "house") }
      .tag(0)

      Text("Profile")
        .tabItem { Label("Profile", systemImage: "person") }
        .tag(1)
    }
  }
}

#Preview { NestedNavigationDemo() }

// Output: Home with a [Go deeper] button. Tap it three times: Level 1, Level 2, Level 3.
//   Now tap the Home icon in the tab bar again: you jump straight back to the Home screen.
//   Switch to Profile and back: Home keeps its place, as long as you do not tap Home twice.
