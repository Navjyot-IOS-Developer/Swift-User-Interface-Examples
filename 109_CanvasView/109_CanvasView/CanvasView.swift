//
//  CanvasView.swift
//  109_CanvasView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct CanvasView: View {
  var body: some View {
    Canvas { context, size in
      // 10 circles, each one a little more solid than the last
      for i in 0..<10 {
        let x = CGFloat(i) * size.width / 10 + 8
        let rect = CGRect(x: x, y: size.height / 2 - 15, width: 30, height: 30)
        context.fill(Path(ellipseIn: rect),
                     with: .color(Color.blue.opacity(Double(i + 1) / 10)))
      }

      // a grey line along the bottom
      var line = Path()
      line.move(to: CGPoint(x: 0, y: size.height - 8))
      line.addLine(to: CGPoint(x: size.width, y: size.height - 8))
      context.stroke(line, with: .color(Color.gray), lineWidth: 2)
    }
    .frame(height: 120)
  }
}

#Preview { CanvasView() }

// Output: a row of 10 blue circles fading from pale (left) to solid (right), above a grey line.
