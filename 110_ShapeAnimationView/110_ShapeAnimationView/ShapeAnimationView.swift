//
//  ShapeAnimationView.swift
//  110_ShapeAnimationView
//
//  Created by Nav on 10/12/26.
//
import SwiftUI

// A custom shape that CAN animate: a bar whose length is a fraction of the width
struct Bar: Shape {
  var fraction: Double

  var animatableData: Double {                         // tells SwiftUI: animate 'fraction'
    get { fraction }
    set { fraction = newValue }
  }

  func path(in rect: CGRect) -> Path {
    Path(CGRect(x: rect.minX, y: rect.minY, width: rect.width * fraction, height: rect.height))
  }
}

struct ShapeAnimationView: View {
  @State private var isOn = false

  var body: some View {
    VStack(spacing: 24) {
      RoundedRectangle(cornerRadius: isOn ? 60 : 0)          // built-in: the corners animate
        .fill(Color.indigo)
        .frame(width: 120, height: 120)

      Bar(fraction: isOn ? 1 : 0.2)                          // custom: the length animates
        .fill(Color.green)
        .frame(width: 200, height: 14)

      Button("Animate") {
        withAnimation(.easeInOut(duration: 1)) { isOn.toggle() }
      }
      .buttonStyle(.borderedProminent)
    }
    .padding()
  }
}

#Preview { ShapeAnimationView() }

// Output: a sharp indigo square and a short green bar. Tap Animate: the square smoothly turns into
// a circle while the bar grows to full length. Tap again to go back.
