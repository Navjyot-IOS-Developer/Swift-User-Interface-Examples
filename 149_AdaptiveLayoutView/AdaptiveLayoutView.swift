//
//  AdaptiveLayoutView.swift
//  149_AdaptiveLayoutView
//
//  Created by Nav on 12/12/26.
//
import SwiftUI

struct AdaptiveLayoutView: View {
  @Environment(\.horizontalSizeClass) private var sizeClass      // .compact or .regular

  var body: some View {
    VStack(spacing: 16) {
      Text(sizeClass == .compact ? "Compact width (phone)" : "Regular width (iPad)")
        .font(.headline)

      if sizeClass == .compact {
        VStack(spacing: 12) {                              // narrow: a column
          panel("Menu", .blue)
          panel("Content", .green)
        }
      } else {
        HStack(spacing: 12) {                              // wide: a row
          panel("Menu", .blue)
          panel("Content", .green)
        }
      }
    }
    .padding()
  }

  private func panel(_ title: String, _ color: Color) -> some View {
    RoundedRectangle(cornerRadius: 14)
      .fill(color.opacity(0.3))
      .frame(height: 90)
      .overlay(Text(title))
  }
}

#Preview("iPhone") { AdaptiveLayoutView() }
#Preview("Regular width") {
  AdaptiveLayoutView().environment(\.horizontalSizeClass, .regular)
}

// Output:
//   iPhone preview:   "Compact width (phone)"  Menu above Content (a column)
//   Regular preview:  "Regular width (iPad)"   Menu beside Content (a row)
