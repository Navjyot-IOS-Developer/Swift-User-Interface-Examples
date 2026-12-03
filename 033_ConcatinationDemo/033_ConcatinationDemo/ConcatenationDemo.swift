import SwiftUI

struct ConcatenationDemo: View {
  var body: some View {
    // Build the styled pieces first. Each one is still a Text
    let price = Text("$99").bold().foregroundStyle(.green)      // foregroundStyle on Text: iOS 17+
    let discount = Text("20% off").italic().foregroundStyle(.red)

    VStack(alignment: .leading, spacing: 20) {

      // 1. The + operator joins Text values
      //    (it still works. On the newest SDK Xcode may suggest interpolation instead)
      Text("Total: ") + price + Text(" today")

      // 2. String interpolation: put a styled Text INSIDE another Text (recommended)
      Text("Special price \(price), \(discount) for you!")

      // 3. An icon in the middle of a sentence
      Text("I really love SwiftUI \(Image(systemName: "heart.fill"))")
        .foregroundStyle(.red)

      // 4. Real use: a long sentence that wraps over lines with styled words
      Text("By tapping Continue you agree to our \(Text("Terms of Service").bold().underline()) and our \(Text("Privacy Policy").bold().underline()).")
        .font(.footnote)
        .foregroundStyle(.secondary)
    }
    .padding()
  }
}

#Preview { ConcatenationDemo() }

