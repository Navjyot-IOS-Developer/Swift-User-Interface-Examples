//
//  AlignmentGuideView.swift
//  133_AlignmentGuideView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct AlignmentGuideView: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 12) {         // everyone lines up on the LEADING line

      Text("Normal line")
        .background(Color.gray.opacity(0.2))

      Text("Indented by 30")
        .alignmentGuide(.leading) { _ in -30 }      // its leading line is 30 points to the LEFT,
        .background(Color.blue.opacity(0.2))        // so the view moves 30 points RIGHT

      Text("Centered on the line")
        .alignmentGuide(.leading) { dimensions in
          dimensions[HorizontalAlignment.center]  // its CENTER sits on the leading line
        }
        .background(Color.green.opacity(0.2))
    }
    .padding(.leading, 120)                             // room so the third view stays visible
  }
}

#Preview { AlignmentGuideView() }

// Output:
//   Normal line              <- starts at the left line
//        Indented by 30      <- starts 30 points to the right of that line
//   Centered on the line     <- half of it sticks out to the LEFT of the line
