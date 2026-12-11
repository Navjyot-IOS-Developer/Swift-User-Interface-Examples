//
//  LazyVGridView.swift
//  137_LazyVGridView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct LazyVGridView: View {
  // Three columns that share the width equally.
  // For a grid that adds columns on wider screens, use: [GridItem(.adaptive(minimum: 100))]
  private let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

  var body: some View {
    ScrollView {
      LazyVGrid(columns: columns, spacing: 12) {   // spacing = the gap between rows
        ForEach(1...30, id: \.self) { number in
          RoundedRectangle(cornerRadius: 12)
            .fill(Color.indigo.opacity(0.3))
            .frame(height: 80)
            .overlay(Text("\(number)"))
        }
      }
      .padding()
    }
  }
}

#Preview { LazyVGridView() }

// Output: a scrolling grid with 3 columns and 10 rows of indigo tiles numbered 1 to 30.
