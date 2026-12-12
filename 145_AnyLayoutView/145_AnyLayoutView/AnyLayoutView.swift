//
//  AnyLayoutView.swift
//  145_AnyLayoutView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct AnyLayoutView: View {
  @State private var isVertical = false

  var body: some View {
    // Choose the layout. The views below stay the same
    let layout = isVertical
    ? AnyLayout(VStackLayout(spacing: 12))
    : AnyLayout(HStackLayout(spacing: 12))

    VStack(spacing: 30) {
      layout {
        Circle().fill(Color.blue).frame(width: 50, height: 50)
        Circle().fill(Color.green).frame(width: 50, height: 50)
        Circle().fill(Color.orange).frame(width: 50, height: 50)
      }
      .animation(.spring, value: isVertical)           // the circles glide to their new places

      Toggle("Vertical", isOn: $isVertical)
        .padding(.horizontal, 40)
    }
  }
}

#Preview { AnyLayoutView() }

// Output: three circles in a row. Turn the toggle ON: the same three circles glide into a column.
// With an ordinary if / else between HStack and VStack, the views would be rebuilt and could not animate.
