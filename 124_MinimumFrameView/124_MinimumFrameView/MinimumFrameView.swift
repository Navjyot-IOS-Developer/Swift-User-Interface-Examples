//
//  MinimumFrameView.swift
//  124_MinimumFrameView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct MinimumFrameView: View {
  var body: some View {
    VStack(spacing: 20) {
      Text("OK")                                      // short text: the box is at least 100 wide
        .frame(minWidth: 100, minHeight: 44)
        .background(Color.blue.opacity(0.3))

      Text("A much longer button label")              // long text: the box grows beyond 100
        .frame(minWidth: 100, minHeight: 44)
        .background(Color.blue.opacity(0.3))
    }
  }
}

#Preview { MinimumFrameView() }

// Output:
//   [     OK     ]                        <- exactly the minimum: 100 x 44
//   [ A much longer button label ]         <- wider than 100, because the text needs it
