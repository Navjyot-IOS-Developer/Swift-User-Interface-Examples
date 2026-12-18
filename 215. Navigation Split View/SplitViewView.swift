//
//  SplitViewView.swift
//  215. Navigation Split View
//
//  Created by Nav on 18/12/26.
//

import SwiftUI

struct SplitViewView: View {
  private let fruits = ["Apple", "Banana", "Mango", "Orange"]
  @State private var selected: String?                             // the chosen row

  var body: some View {
    NavigationSplitView {                                        // column 1: the sidebar
      List(fruits, id: \.self, selection: $selected) { fruit in
        Text(fruit)
      }
      .navigationTitle("Fruits")
    } detail: {                                                  // column 2: the detail
      if let selected {
        Text("You chose \(selected)").font(.largeTitle)
      } else {
        Text("Choose a fruit").foregroundStyle(.secondary)
      }
    }
  }
}

#Preview { SplitViewView() }

// Output:
//   iPad or landscape:  left column: the Fruits list.  Right column: "Choose a fruit".
//                       Tap Mango: the right column shows "You chose Mango".
//   iPhone (portrait):  the list fills the screen. Tapping a row pushes the detail like a stack.
