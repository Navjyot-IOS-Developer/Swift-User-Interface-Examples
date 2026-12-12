//
//  ButtonView.swift
//  151_ButtonView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct ButtonView: View {
  @State private var count = 0

  var body: some View {
    VStack(spacing: 20) {
      Text("Taps: \(count)")
        .font(.title2.bold())

      Button("Add 1") {                       // a text label, and the action in { }
        count += 1
      }

      Button {                                // any view can be the label
        count = 0
      } label: {
        Label("Reset", systemImage: "arrow.counterclockwise")
      }
    }
  }
}

#Preview { ButtonView() }

// Output:
//   Taps: 0
//   Add 1                      <- blue text, tap it: the number goes up
//   ↺ Reset                   <- icon and text, tap it: back to 0
