//
//  CustomShapeView.swift
//  099_CustomShapeView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct Diamond: Shape {
  func path(in rect: CGRect) -> Path {
    var path = Path()
    path.move(to: CGPoint(x: rect.midX, y: rect.minY))     // top
    path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))  // right
    path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))  // bottom
    path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))  // left
    path.closeSubpath()
    return path
  }
}

struct CustomShapeView: View {
  var body: some View {
    HStack(spacing: 20) {
      Diamond().fill(Color.purple).frame(width: 50, height: 50)     // small
      Diamond().fill(Color.purple).frame(width: 100, height: 140)   // big and tall
    }
  }
}

#Preview { CustomShapeView() }

// Output: two purple diamonds. The same code draws a small one and a big tall one.
