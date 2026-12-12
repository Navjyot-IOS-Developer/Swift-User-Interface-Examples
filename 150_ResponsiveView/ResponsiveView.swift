//
//  ResponsiveView.swift
//  150_ResponsiveView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct ResponsiveView: View {
  private let products = ["Headphones", "Backpack", "Notebook", "Camera", "Watch", "Speaker", "Keyboard", "Mouse"]

  var body: some View {
    ScrollView {
      // As many columns as fit, each at least 150 wide: 2 on a phone, more on an iPad
      LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 12)], spacing: 12) {
        ForEach(products, id: \.self) { name in
          VStack(spacing: 8) {
            Image(systemName: "shippingbox.fill")
              .font(.largeTitle)                  // scales with the text size
              .foregroundStyle(.blue)
            Text(name)
              .font(.headline)                    // a text style, not a fixed size
          }
          .frame(maxWidth: .infinity)                 // fill the column
          .padding(.vertical, 20)
          .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
        }
      }
      .padding()
    }
  }
}

#Preview("iPhone") { ResponsiveView() }
#Preview("Big text") {
  ResponsiveView().environment(\.dynamicTypeSize, .accessibility2)
}

// Output:
//   iPhone: a grid of 2 columns of product cards. On an iPad: 4 or 5 columns, same code.
//   Big text preview: the text grows, the cards grow with it, nothing is cut off.
