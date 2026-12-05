import SwiftUI

struct ForegroundStyleDemo: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {

      // 1. A plain color
      Text("Red text").foregroundStyle(.red)

      // 2. Hierarchy: the same main color in four strengths
      VStack(alignment: .leading) {
        Text("Primary").foregroundStyle(.primary)
        Text("Secondary").foregroundStyle(.secondary)
        Text("Tertiary").foregroundStyle(.tertiary)
        Text("Quaternary").foregroundStyle(.quaternary)
      }

      // 3. A gradient as the text color
      Text("Gradient text")
        .font(.largeTitle.bold())
        .foregroundStyle(
          LinearGradient(colors: [.pink, .orange], startPoint: .leading, endPoint: .trailing)
        )

      // 4. Icons: one style, or several styles in layers
      HStack(spacing: 24) {
        Image(systemName: "heart.fill")
          .font(.largeTitle)
          .foregroundStyle(.red)

        Image(systemName: "person.crop.circle.badge.checkmark")
          .font(.largeTitle)
          .symbolRenderingMode(.palette)                  // allow 2 or 3 colors
          .foregroundStyle(.blue, .green)                 // layer 1 blue, layer 2 green

        Image(systemName: "cloud.sun.rain.fill")
          .font(.largeTitle)
          .symbolRenderingMode(.multicolor)               // Apple's own colors
      }

      // 5. A style set on a container flows down to every child
      VStack(alignment: .leading) {
        Text("Child one")
        Text("Child two")
        Text("Child three").foregroundStyle(.orange)       // a child can override
      }
      .foregroundStyle(.teal)
    }
    .padding()
  }
}

#Preview { ForegroundStyleDemo() }

// Output (canvas):
//   Red text                                  <- red
//   Primary / Secondary / Tertiary / Quaternary   <- black getting lighter and lighter
//   Gradient text                             <- big letters fading from pink to orange
//   (red heart)  (blue person + green badge)  (colorful cloud, sun, rain)
//   Child one / Child two  <- teal       Child three  <- orange

