import SwiftUI

struct AngularGradientDemo: View {
  @State private var progress = 0.7

  var body: some View {
    VStack(spacing: 24) {

      // 1. A color wheel (end with the first color so the circle closes smoothly)
      Circle()
        .fill(AngularGradient(colors: [.red, .yellow, .green, .cyan, .blue, .purple, .red],
                              center: .center))
        .frame(width: 140, height: 140)

      // 2. A gradient ring: Circle().stroke draws only the line
      Circle()
        .stroke(AngularGradient(gradient: Gradient(colors: [.blue, .purple, .pink, .blue]),
                                center: .center),
                lineWidth: 16)
        .frame(width: 120, height: 120)

      // 3. A progress ring with a gradient (drag the slider)
      ZStack {
        Circle()
          .stroke(Color.gray.opacity(0.2), lineWidth: 16)             // grey track
        Circle()
          .trim(from: 0, to: progress)                                // show only part
          .stroke(AngularGradient(colors: [.green, .mint, .teal],
                                  center: .center,
                                  startAngle: .degrees(0),
                                  endAngle: .degrees(360)),
                  style: StrokeStyle(lineWidth: 16, lineCap: .round))
          .rotationEffect(.degrees(-90))                              // start from the top
        Text("\(Int(progress * 100))%")
          .font(.title2.bold())
      }
      .frame(width: 120, height: 120)

      Slider(value: $progress, in: 0...1)
        .padding(.horizontal)
    }
    .padding()
  }
}

#Preview { AngularGradientDemo() }

// Output (canvas):
//   ( color wheel: red, yellow, green, cyan, blue, purple around the circle )
//   ( ring that blends blue, purple, pink and back to blue )
//   ( progress ring in green to teal, 70% full, with "70%" in the middle )
//   o-------------o-----   <- slider changes the ring

