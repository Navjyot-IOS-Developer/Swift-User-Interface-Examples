//
//  TabCustomizationDemo.swift
//  228. Tab Customization
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct TabCustomizationDemo: View {
  @State private var hideBar = false

  var body: some View {
    TabView {
      VStack(spacing: 20) {
        Text("Inbox").font(.title)
        Toggle("Hide the tab bar", isOn: $hideBar)
          .padding(.horizontal, 40)
      }
      .toolbar(hideBar ? .hidden : .visible, for: .tabBar)    // show or hide the bar
      .tabItem { Label("Inbox", systemImage: "tray") }
      .badge(3)                                               // a red number on the tab

      Text("Offers")
        .tabItem { Label("Offers", systemImage: "tag") }
        .badge("New")                                       // a text badge

      Text("Profile")
        .tabItem { Label("Profile", systemImage: "person") }
    }
    .tint(.orange)                                              // the color of the selected tab
  }
}

#Preview { TabCustomizationDemo() }

// Output:
//   Tab bar:  Inbox (red 3)   Offers (red "New")   Profile
//   The selected tab is orange instead of blue.
//   Turn on the toggle: the tab bar slides away. Turn it off: it returns.
