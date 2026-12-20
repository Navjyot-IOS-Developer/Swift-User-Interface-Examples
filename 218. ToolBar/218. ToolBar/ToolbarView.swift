//
//  ToolbarView.swift
//  218. ToolBar
//
//  Created by Nav on 19/12/26.
//

import SwiftUI

struct ToolbarView: View {
  @State private var count = 0

  var body: some View {
    NavigationStack {
      VStack(spacing: 12) {
        Text("Items: \(count)").font(.largeTitle.bold())
        Text("Use the buttons in the bars").foregroundStyle(.secondary)
      }
      .navigationTitle("Toolbar")
      .toolbar {
        Button { count += 1 } label: {                      // goes to the top right by default
          Image(systemName: "plus")
        }

        ToolbarItem(placement: .bottomBar) {                // a bar at the bottom of the screen
          Button("Reset") { count = 0 }
        }
      }
    }
  }
}

#Preview { ToolbarView() }

// Output:
//   Title "Toolbar" with a + button at the top right.
//   "Items: 0" in the middle and a "Reset" button in a bar at the bottom.
//   Tap +: the number goes up. Tap Reset: back to 0.
