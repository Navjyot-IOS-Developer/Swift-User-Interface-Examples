
import SwiftUI

@available(iOS 18.0, *)
struct MeshGradientDemo: View {

  // 9 colors for a 3 x 3 grid, row by row
  private let meshColors: [Color] = [
    .purple, .indigo, .blue,        // top row
    .pink,   .orange, .cyan,        // middle row
    .red,    .yellow, .mint         // bottom row
  ]

  // 9 points. Only the middle point (x, y) is allowed to move
  private func points(x: Float, y: Float) -> [SIMD2<Float>] {
    [
      [0.0, 0.0], [0.5, 0.0], [1.0, 0.0],      // top row (on the top edge)
      [0.0, 0.5], [x, y],     [1.0, 0.5],      // middle row (only the center moves)
      [0.0, 1.0], [0.5, 1.0], [1.0, 1.0]       // bottom row (on the bottom edge)
    ]
  }

  var body: some View {
    VStack(spacing: 24) {

      // 1. A still mesh
      MeshGradient(width: 3, height: 3,
                   points: points(x: 0.5, y: 0.5),
                   colors: meshColors)
      .frame(height: 180)
      .clipShape(RoundedRectangle(cornerRadius: 24))

      // 2. An animated mesh: the center point moves in a circle over time
      TimelineView(.animation) { timeline in
        let t = timeline.date.timeIntervalSinceReferenceDate
        let x = Float(0.5 + 0.3 * sin(t))
        let y = Float(0.5 + 0.3 * cos(t * 0.8))

        MeshGradient(width: 3, height: 3,
                     points: points(x: x, y: y),
                     colors: meshColors)
      }
      .frame(height: 180)
      .clipShape(RoundedRectangle(cornerRadius: 24))

      // 3. As a background behind text
      Text("Mesh background")
        .font(.title.bold())
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .frame(height: 100)
        .background {
          MeshGradient(width: 3, height: 3,
                       points: points(x: 0.4, y: 0.6),
                       colors: meshColors)
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    .padding()
  }
}

#Preview {
  if #available(iOS 18.0, *) {            // protect older iOS versions
    MeshGradientDemo()
  }
}

