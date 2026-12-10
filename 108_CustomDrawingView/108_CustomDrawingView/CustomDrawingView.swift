//
//  CustomDrawingView.swift
//  108_CustomDrawingView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

// A custom curve for the mouth
struct Smile: Shape {
  func path(in rect: CGRect) -> Path {
    var path = Path()
    path.move(to: CGPoint(x: rect.minX, y: rect.minY))
    path.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.minY),
                      control: CGPoint(x: rect.midX, y: rect.maxY))   // the curve dips down
    return path
  }
}

struct CustomDrawingView: View {
  var body: some View {
    ZStack {
      Circle().fill(Color.yellow)                                    // face
      Circle().fill(Color.black).frame(width: 14, height: 14).offset(x: -26, y: -18)   // left eye
      Circle().fill(Color.black).frame(width: 14, height: 14).offset(x: 26, y: -18)    // right eye
      Smile()                                                        // mouth
        .stroke(Color.black, lineWidth: 5)
        .frame(width: 60, height: 24)
        .offset(y: 22)
    }
    .frame(width: 160, height: 160)
  }
}

#Preview { CustomDrawingView() }

// Output: a yellow smiley face with two black eyes and a curved smile.
