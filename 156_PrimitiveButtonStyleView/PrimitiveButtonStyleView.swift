//
//  PrimitiveButtonStyleView.swift
//  156_PrimitiveButtonStyleView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

// The action runs ONLY on a double tap
struct DoubleTapButtonStyle: PrimitiveButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .padding(.horizontal, 24)
      .padding(.vertical, 12)
      .background(Color.purple, in: Capsule())
      .foregroundStyle(.white)
      .onTapGesture(count: 2) {                   // wait for TWO taps
        configuration.trigger()                 // now run the Button's action
      }
  }
}

struct PrimitiveButtonStyleView: View {
  @State private var likes = 0

  var body: some View {
    VStack(spacing: 20) {
      Text("Likes: \(likes)").font(.title2.bold())

      Button("Double tap to like") {
        likes += 1
      }
      .buttonStyle(DoubleTapButtonStyle())
    }
  }
}

#Preview { PrimitiveButtonStyleView() }

// Output: "Likes: 0" and a purple pill. A single tap does nothing.
// Double tap quickly: "Likes: 1", "Likes: 2", ...
