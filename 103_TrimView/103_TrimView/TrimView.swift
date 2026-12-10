//
//  TrimView.swift
//  103_TrimView
//
//  Created by Nav on 10/12/26.
//
import SwiftUI

struct TrimView: View {
  @State private var progress = 0.7

  var body: some View {
    VStack(spacing: 24) {
      Circle()
        .trim(from: 0, to: progress)                 // show only the first part of the ring
        .stroke(Color.blue, lineWidth: 14)
        .frame(width: 120, height: 120)

      Slider(value: $progress, in: 0...1)              // drag to change the part shown
        .padding(.horizontal)
    }
    .padding()
  }
}

#Preview { TrimView() }

// Output: a blue arc that covers 70% of a circle, starting at the 3 o'clock position.
// Drag the slider: the arc grows and shrinks.
