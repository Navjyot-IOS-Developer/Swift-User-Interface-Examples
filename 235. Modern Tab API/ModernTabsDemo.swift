//
//  ModernTabsDemo.swift
//  235. Modern Tab API
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

@available(iOS 18.0, *)
struct ModernTabsDemo: View {
  enum ModernTab: Hashable { case home, search, songs, settings }

  @State private var selection: ModernTab = .home

  var body: some View {
    TabView(selection: $selection) {
      Tab("Home", systemImage: "house", value: ModernTab.home) {          // no .tabItem, no .tag
        Text("Home").font(.largeTitle)
      }

      Tab("Search", systemImage: "magnifyingglass", value: ModernTab.search) {
        Text("Search").font(.largeTitle)
      }

      TabSection("Library") {                                             // a group in the sidebar
        Tab("Songs", systemImage: "music.note", value: ModernTab.songs) {
          Text("Songs").font(.largeTitle)
        }
        Tab("Settings", systemImage: "gearshape", value: ModernTab.settings) {
          Text("Settings").font(.largeTitle)
        }
      }
    }
    .tabViewStyle(.sidebarAdaptable)                                        // sidebar on iPad
  }
}

#Preview {
  if #available(iOS 18.0, *) {                                                // protect older iOS
    ModernTabsDemo()
  }
}

// Output:
//   iPhone: a normal tab bar with Home, Search, and a Library entry.
//   iPad: a tab bar at the top with a button that opens a sidebar with Home, Search
//         and the section "Library" containing Songs and Settings.
