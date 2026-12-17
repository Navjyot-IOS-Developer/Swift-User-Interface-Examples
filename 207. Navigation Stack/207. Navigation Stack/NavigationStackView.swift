//
//  NavigationStackView.swift
//  207. Navigation Stack
//
//  Created by Nav on 17/12/26.
//

import SwiftUI

struct NavigationStackView: View {
  var body: some View {
    NavigationStack {                                         // ONE stack for the whole flow
      List {
        NavigationLink("Profile") { StackDetailView(title: "Profile") }
        NavigationLink("Settings") { StackDetailView(title: "Settings") }
      }
      .navigationTitle("Home")                              // the title of the root screen
    }
  }
}

struct StackDetailView: View {
  let title: String

  var body: some View {
    Text("This is \(title)")
      .font(.title2)
      .navigationTitle(title)                               // each screen sets its own title
  }
}

#Preview { NavigationStackView() }

// Output:
//   Home (large title)
//   Profile  >
//   Settings >           <- tap a row: the next screen slides in from the right
//   A back button "< Home" appears. Tap it or swipe from the left edge to go back.
