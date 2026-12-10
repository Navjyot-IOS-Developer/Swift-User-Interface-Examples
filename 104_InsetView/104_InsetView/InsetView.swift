//
//  InsetView.swift
//  104_InsetView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct InsetView: View {
  var body: some View {
    ZStack {
      RoundedRectangle(cornerRadius: 30)                       // outer layer
        .fill(Color.indigo)
      RoundedRectangle(cornerRadius: 30)
        .inset(by: 14)                                       // 14 points smaller on each side
        .fill(Color.purple)
      RoundedRectangle(cornerRadius: 30)
        .inset(by: 28)                                       // 28 points smaller
        .fill(Color.pink)
    }
    .frame(width: 200, height: 140)
  }
}

#Preview { InsetView() }

// Output: three rounded boxes inside each other: indigo outside, purple in the middle, pink in the center.
