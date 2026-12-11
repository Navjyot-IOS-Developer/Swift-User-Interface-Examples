//
//  LazyHGridView.swift
//  138_LazyHGridView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct LazyHGridView: View {
  private let rows = [GridItem(.fixed(60)), GridItem(.fixed(60))]    // two rows, 60 tall each

  var body: some View {
    ScrollView(.horizontal, showsIndicators: false) {
      LazyHGrid(rows: rows, spacing: 12) {                       // spacing = the gap between columns
        ForEach(1...40, id: \.self) { number in
          RoundedRectangle(cornerRadius: 12)
            .fill(Color.green.opacity(0.35))
            .frame(width: 90)
            .overlay(Text("\(number)"))
        }
      }
      .padding(.horizontal)
    }
    .frame(height: 150)
  }
}

#Preview { LazyHGridView() }

// Output: two rows of green tiles that you scroll sideways. Tiles fill the first column
// from top to bottom, then the next column, and so on.
