//
//  FlexibleFrameView.swift
//  123_FlexibleFrameView
//
//  Created by Nav on 11/12/26.
//
import SwiftUI

struct FlexibleFrameView: View {
  var body: some View {
    VStack(spacing: 16) {
      Text("As wide as it can be")
        .frame(maxWidth: .infinity)                 // grows to the full width
        .background(Color.green.opacity(0.3))

      HStack(spacing: 8) {                            // three equal columns
        Text("A").frame(maxWidth: .infinity).background(Color.blue.opacity(0.3))
        Text("B").frame(maxWidth: .infinity).background(Color.blue.opacity(0.3))
        Text("C").frame(maxWidth: .infinity).background(Color.blue.opacity(0.3))
      }

      Color.orange.opacity(0.3)                       // fills the width AND the height left over
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    .padding()
  }
}

#Preview { FlexibleFrameView() }

// Output:
//   [        As wide as it can be        ]   <- full width
//   [   A   ][   B   ][   C   ]               <- three equal parts
//   [ big orange area below, filling the rest of the screen ]
