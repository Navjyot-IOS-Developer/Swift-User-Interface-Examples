//
//  ControlGroupView.swift
//  162_ControlGroupView
//
//  Created by Nav on 13/12/26.
//

import SwiftUI

struct ControlGroupView: View {
  @State private var action = "None"

  var body: some View {
    VStack(spacing: 28) {
      Text("Last action: \(action)").font(.headline)

      ControlGroup {                                   // three related buttons, one group
        Button("Cut") { action = "Cut" }
        Button("Copy") { action = "Copy" }
        Button("Paste") { action = "Paste" }
      }

      ControlGroup {                                   // a previous / next pair
        Button { action = "Previous" } label: { Image(systemName: "chevron.left") }
        Button { action = "Next" } label: { Image(systemName: "chevron.right") }
      }
      .controlGroupStyle(.navigation)                  // the "back and forward" look (iOS 16+)
    }
    .padding()
  }
}

#Preview { ControlGroupView() }

// Output:
//   Last action: None
//   [ Cut | Copy | Paste ]     <- one connected group with thin dividers
//   [ < | > ]                  <- a small connected pair of arrows
