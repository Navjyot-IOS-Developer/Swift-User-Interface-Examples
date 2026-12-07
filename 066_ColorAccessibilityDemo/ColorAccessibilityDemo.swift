//
//  ColorAccessibilityDemo.swift
//  066_ColorAccessibilityDemo
//
//  Created by Nav on 07/12/26.
//

import SwiftUI

struct ColorAccessibilityDemo: View {
  // Read the user's accessibility settings
  @Environment(\.colorSchemeContrast) private var contrast              // .standard or .increased
  @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

  // A status row: color AND icon AND words
  private func statusRow(text: String, icon: String, color: Color) -> some View {
    Label(text, systemImage: icon)
      .foregroundStyle(color)
      .font(.headline)
  }
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {

      // 1. BAD: only a colored dot tells the status (invisible to color blind users)
      HStack {
        Circle().fill(Color.green).frame(width: 14, height: 14)
        Text("Order status")
      }
      // 2. GOOD: color + icon + words
      statusRow(text: "Paid", icon: "checkmark.circle.fill", color: .green)
      statusRow(text: "Failed", icon: "xmark.octagon.fill", color: .red)
      // 3. Contrast: the first text is hard to read, the second is clear
      Text("Low contrast text (avoid)")
        .foregroundStyle(Color(white: 0.78))
        .padding(8)
        .background(Color.white)
      Text("Good contrast text")
        .foregroundStyle(Color(white: 0.2))
        .padding(8)
        .background(Color.white)
      // 4. Adapt to the user's settings
      let cardStyle: AnyShapeStyle = reduceTransparency
      ? AnyShapeStyle(Color(.secondarySystemBackground))    // solid when transparency is reduced
      : AnyShapeStyle(.ultraThinMaterial)                   // frosted otherwise

      Text("I adapt to accessibility settings")
        .padding()
        .background(cardStyle, in: RoundedRectangle(cornerRadius: 12))
        .overlay(
          RoundedRectangle(cornerRadius: 12)
            .stroke(Color.primary, lineWidth: contrast == .increased ? 2 : 0)   // border only if needed
        )
    }
    .padding()
    .background(Color(.systemGray5))
  }
}

#Preview {
    ColorAccessibilityDemo()
}
