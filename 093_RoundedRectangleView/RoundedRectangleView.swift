//
//  RoundedRectangleView.swift
//  093_RoundedRectangleView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct RoundedRectangleView: View {
  var body: some View {
    HStack(spacing: 16) {
      RoundedRectangle(cornerRadius: 8)                          // small radius
        .fill(Color.indigo).frame(width: 90, height: 90)

      RoundedRectangle(cornerRadius: 30)                         // big radius
        .fill(Color.pink).frame(width: 90, height: 90)

      RoundedRectangle(cornerRadius: 30, style: .continuous)     // smooth Apple-style corner
        .fill(Color.teal).frame(width: 90, height: 90)
    }
    .padding()
  }
}

#Preview { RoundedRectangleView() }

// Output: three squares: slightly rounded, very rounded, and very rounded with a smoother curve.
