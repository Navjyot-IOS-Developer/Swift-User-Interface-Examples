//
//  EdgeInsetsView.swift
//  127_EdgeInsetsView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct EdgeInsetsView: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 20) {

      Text("Four different sides")                    // a different value for every side
        .padding(EdgeInsets(top: 4, leading: 40, bottom: 20, trailing: 8))
        .background(Color.purple.opacity(0.3))

      Text("Top and leading")                         // a list of sides, one value
        .padding([.top, .leading], 30)
        .background(Color.purple.opacity(0.3))

      Text("Top and bottom")                          // .vertical means top + bottom
        .padding(.vertical, 20)
        .background(Color.purple.opacity(0.3))
    }
    .padding()
  }
}

#Preview { EdgeInsetsView() }

// Output: three purple boxes with space only where you asked for it:
//   1: a lot of space on the left and bottom, a little on top and right
//   2: space on the top and the left only
//   3: space above and below only
