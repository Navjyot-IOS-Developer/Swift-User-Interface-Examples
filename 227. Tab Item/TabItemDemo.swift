//
//  TabItemDemo.swift
//  227. Tab Item
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct TabItemDemo: View {
  var body: some View {
    TabView {
      Text("Home")
        .tabItem {
          Label("Home", systemImage: "house")            // the simplest form
        }

      Text("Cart")
        .tabItem {
          Image(systemName: "cart")                      // an image and a text
          Text("Cart")
        }

      Text("Settings")
        .tabItem {
          Label("Settings", systemImage: "gearshape")
        }
    }
  }
}

#Preview { TabItemDemo() }

// Output: three tabs with an icon above a title:  🏠 Home   🛒 Cart   ⚙ Settings
// The selected tab uses the FILLED version of its icon automatically (house becomes house.fill).
