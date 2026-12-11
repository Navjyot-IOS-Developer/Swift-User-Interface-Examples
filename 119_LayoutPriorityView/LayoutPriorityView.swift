//
//  LayoutPriorityView.swift
//  119_LayoutPriorityView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct LayoutPriorityView: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 24) {

      // WITHOUT priority: both texts are squeezed and cut with ...
      HStack {
        Text("Wireless Noise Cancelling Headphones")
          .lineLimit(1)
        Text("$129.99 only today")
          .lineLimit(1)
      }
      .frame(width: 300)
      .border(Color.gray)

      // WITH priority: the price gets its space first, only the name is cut
      HStack {
        Text("Wireless Noise Cancelling Headphones")
          .lineLimit(1)
        Text("$129.99 only today")
          .lineLimit(1)
          .layoutPriority(1)                      // this view is served first
      }
      .frame(width: 300)
      .border(Color.gray)
    }
    .padding()
  }
}

#Preview { LayoutPriorityView() }

// Output (each row is 300 points wide):
//   [ Wireless Noise Ca...   $129.99 on... ]    <- both parts are cut
//   [ Wireless Noise...      $129.99 only today ]  <- the price is complete, the name is cut
