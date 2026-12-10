//
//  ShapeProtocolView.swift
//  091_ShapeProtocolView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

// The smallest possible Shape: it just draws a triangle in whatever rectangle it gets
struct Triangle: Shape {
  func path(in rect: CGRect) -> Path {
    var path = Path()
    path.move(to: CGPoint(x: rect.midX, y: rect.minY))     // top middle
    path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))  // bottom right
    path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))  // bottom left
    path.closeSubpath()
    return path
  }
}

struct ShapeProtocolView: View {
  var body: some View {
    Triangle()                       // used like any other shape
      .fill(Color.orange)
      .frame(width: 120, height: 100)
  }
}

#Preview { ShapeProtocolView() }

// Output: an orange triangle, 120 wide and 100 tall.
