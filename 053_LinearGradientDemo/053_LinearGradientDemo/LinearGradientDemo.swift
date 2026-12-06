import SwiftUI

struct LinearGradientDemo: View {
  var body: some View {
    ScrollView {
      VStack(spacing: 18) {

        // 1. Left to right
        gradientBox(.leading, .trailing)

        // 2. Top to bottom
        gradientBox(.top, .bottom)

        // 3. Diagonal
        gradientBox(.topLeading, .bottomTrailing)

        // 4. A custom angle: UnitPoint uses x and y from 0 to 1
        gradientBox(UnitPoint(x: 0.2, y: 0), UnitPoint(x: 0.8, y: 1))

        // 5. A gradient button
        Text("Get Started")
          .bold()
          .foregroundStyle(.white)
          .frame(maxWidth: .infinity)
          .padding()
          .background(
            LinearGradient(colors: [.orange, .pink], startPoint: .leading, endPoint: .trailing),
            in: Capsule()
          )

        // 6. A scrim: transparent at the top, dark at the bottom, so white text is readable
        ZStack(alignment: .bottomLeading) {
          Color.teal                                   // stands in for a photo
          LinearGradient(colors: [.clear, .black.opacity(0.7)],
                         startPoint: .top, endPoint: .bottom)
          Text("Beach Sunset")
            .font(.title2.bold())
            .foregroundStyle(.white)
            .padding()
        }
        .frame(height: 140)
        .clipShape(RoundedRectangle(cornerRadius: 16))

        // 7. A gradient border
        RoundedRectangle(cornerRadius: 16)
          .stroke(LinearGradient(colors: [.blue, .purple, .pink],
                                 startPoint: .leading, endPoint: .trailing),
                  lineWidth: 4)
          .frame(height: 60)
      }
      .padding()
    }
  }

  // A small helper so we do not repeat the same code
  private func gradientBox(_ start: UnitPoint, _ end: UnitPoint) -> some View {
    RoundedRectangle(cornerRadius: 16)
      .fill(LinearGradient(colors: [.blue, .purple], startPoint: start, endPoint: end))
      .frame(height: 70)
  }
}

#Preview { LinearGradientDemo() }
