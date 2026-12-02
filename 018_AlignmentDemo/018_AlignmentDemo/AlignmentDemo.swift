//
//  AlignmentDemo.swift
//  018_AlignmentDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct AlignmentDemo: View {
  private let sample = "This is a longer text that needs more than one line to show"

    var body: some View {
      VStack(spacing: 20) {

        // 1. Lines inside the text block
        Text(sample).multilineTextAlignment(.leading) // lines start on the left
        Text(sample).multilineTextAlignment(.center) // lines are centered
        Text(sample).multilineTextAlignment(.trailing) // lines end on the right

        Divider()

        // 2 The whole block a short single line text sits in the middle by default
        // give it the full width then choose where it goes
        Text("left block")
          .frame(maxWidth: .infinity, alignment: .leading)

        Text("Right block")
          .frame(maxWidth: .infinity, alignment: .trailing)

        Divider()

        // 3. VStack alignment moves every child together
        VStack(alignment: .leading, spacing: 4) {
          Text("Title").font(.headline)
          Text("Subtitle").font(.subheadline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
      }
      .padding()

    }
}

#Preview {
    AlignmentDemo()
}
