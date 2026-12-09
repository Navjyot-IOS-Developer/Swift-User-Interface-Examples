//
//  CustomShapesDemo.swift
//  084_CustomShapesDemo
//
//  Created by Nav on 09/12/26.
//
import SwiftUI

// 1. A hexagon: 6 corners placed around a circle
struct Hexagon: Shape {
  func path(in rect: CGRect) -> Path {
    var path = Path()
    let center = CGPoint(x: rect.midX, y: rect.midY)
    let radius = min(rect.width, rect.height) / 2

    for i in 0..<6 {
      let angle = Double(i) * .pi / 3 - .pi / 2          // 60 degrees apart, start at the top
      let point = CGPoint(x: center.x + radius * cos(angle),
                          y: center.y + radius * sin(angle))
      if i == 0 { path.move(to: point) }                 // first corner: put the pen down
      else { path.addLine(to: point) }                   // other corners: draw a line
    }
    path.closeSubpath()                                    // go back to the start
    return path
  }
}

// 2. A star: 10 points, alternating far (outer) and near (inner) from the center
struct Star: Shape {
  func path(in rect: CGRect) -> Path {
    var path = Path()
    let center = CGPoint(x: rect.midX, y: rect.midY)
    let outer = min(rect.width, rect.height) / 2
    let inner = outer * 0.45

    for i in 0..<10 {
      let radius = i.isMultiple(of: 2) ? outer : inner
      let angle = Double(i) * .pi / 5 - .pi / 2
      let point = CGPoint(x: center.x + radius * cos(angle),
                          y: center.y + radius * sin(angle))
      if i == 0 { path.move(to: point) } else { path.addLine(to: point) }
    }
    path.closeSubpath()
    return path
  }
}

// 3. A rectangle with a wavy bottom edge (great for headers)
struct WaveBottom: Shape {
  func path(in rect: CGRect) -> Path {
    var path = Path()
    path.move(to: .zero)                                           // top left
    path.addLine(to: CGPoint(x: rect.maxX, y: 0))                  // top right
    path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - 30))     // down the right side
    path.addQuadCurve(to: CGPoint(x: 0, y: rect.maxY - 30),        // curve back to the left
                      control: CGPoint(x: rect.midX, y: rect.maxY + 20))
    path.closeSubpath()
    return path
  }
}

struct CustomShapesDemo: View {
  var body: some View {
    ScrollView {
      VStack(spacing: 28) {

        HStack(spacing: 24) {
          // Hexagon avatar with a white border
          Image("profile")
            .resizable()
            .scaledToFill()
            .frame(width: 120, height: 120)
            .clipShape(Hexagon())
            .overlay(Hexagon().stroke(Color.white, lineWidth: 4))
            .shadow(radius: 5)

          // Star shaped photo
          Image("sunset")
            .resizable()
            .scaledToFill()
            .frame(width: 120, height: 120)
            .clipShape(Star())
        }

        // A header photo with a wavy bottom
        Image("sunset")
          .resizable()
          .scaledToFill()
          .frame(height: 190)
          .frame(maxWidth: .infinity)
          .clipShape(WaveBottom())

        // Shapes are also normal views: fill and stroke them like any shape
        Star()
          .fill(LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom))
          .frame(width: 70, height: 70)
      }
      .padding()
    }
  }
}

#Preview { CustomShapesDemo() }

// Output (canvas):
//   ( hexagon profile photo with a white border )   ( star shaped sunset photo )
//   [ wide header photo with a curved, wavy bottom edge ]
//   ★ a gold-orange gradient star
