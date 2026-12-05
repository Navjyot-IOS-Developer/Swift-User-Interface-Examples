import SwiftUI

struct OpacityDemo: View {
  @State private var isDisabled = true

  var body: some View {
    VStack(alignment: .leading, spacing: 20) {

      // 1. Opacity on a COLOR: only the color becomes see-through
      HStack {
        ColorSwatch(name: "1.0", color: Color.blue)
        ColorSwatch(name: "0.6", color: Color.blue.opacity(0.6))
        ColorSwatch(name: "0.3", color: Color.blue.opacity(0.3))
        ColorSwatch(name: "0.1", color: Color.blue.opacity(0.1))
      }

      // 2. Real use: a soft tinted tag (pale background + strong text)
      Text("New")
        .font(.caption.bold())
        .foregroundStyle(.green)
        .padding(.horizontal, 10)
        .padding(.vertical, 4)
        .background(Color.green.opacity(0.15), in: Capsule())

      // 3. Real use: a dark overlay so white text is easy to read
      ZStack(alignment: .bottomLeading) {
        LinearGradient(colors: [.orange, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
        Color.black.opacity(0.35)                  // the "scrim"
        Text("White text, easy to read")
          .foregroundStyle(.white)
          .bold()
          .padding()
      }
      .frame(height: 100)
      .clipShape(RoundedRectangle(cornerRadius: 14))

      // 4. Opacity on a VIEW: everything inside becomes see-through
      Toggle("Disabled look", isOn: $isDisabled)
      Button("Pay now") { }
        .buttonStyle(.borderedProminent)
        .opacity(isDisabled ? 0.4 : 1)            // fades the whole button
        .disabled(isDisabled)                     // actually prevents tapping
    }
    .padding()
  }
}

// Helper view that was missing
struct ColorSwatch: View {
  let name: String
  let color: Color

  var body: some View {
    VStack(spacing: 6) {
      RoundedRectangle(cornerRadius: 10)
        .fill(color)
        .frame(height: 55)
        .overlay(
          RoundedRectangle(cornerRadius: 10)
            .stroke(Color.gray.opacity(0.25), lineWidth: 1) // subtle border for the faint 0.1 swatch
        )
      Text(name)
        .font(.caption)
        .foregroundStyle(.secondary)
    }
  }
}

#Preview { OpacityDemo() }

