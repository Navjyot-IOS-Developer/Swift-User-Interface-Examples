//
//  PathView.swift
//  098_PathView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct PathView: View {
  var body: some View {
    Path { path in                                       // a simple house
      path.move(to: CGPoint(x: 20, y: 100))            // bottom left
      path.addLine(to: CGPoint(x: 20, y: 50))          // up the left wall
      path.addLine(to: CGPoint(x: 80, y: 10))          // up to the roof tip
      path.addLine(to: CGPoint(x: 140, y: 50))         // down the roof
      path.addLine(to: CGPoint(x: 140, y: 100))        // down the right wall
      path.closeSubpath()                              // back to the start
    }
    .fill(Color.brown)
    .frame(width: 160, height: 110)
  }
}

#Preview { PathView() }

// Output: a brown house shape with a pointed roof.
