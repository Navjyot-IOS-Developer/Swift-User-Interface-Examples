import SwiftUI

struct ArticleCard: View {
  private let category = "swiftui"
  private let title = "Why Good Typography Makes Your App Look Professional"
  private let summary = "Text is on almost every screen. When you choose sizes, weights, colors and spacing with care, your app feels clean, clear and trustworthy. Users read faster and trust the app more. This is why professional apps spend so much time on text."
  private let author = "Nav"
  private let minutes = 5

  @State private var isExpanded = false

  var body: some View {
    // Styled pieces first (Topic 18), joined inside normal text later
    let authorName = Text(author).bold()
    let published = Text(Date.now, format: .dateTime.day().month(.abbreviated).year())   // Bonus B

    VStack(alignment: .leading, spacing: 10) {

      // Small spaced capital label (Bonus A, Topic 12)
      Text(category)
        .font(.caption.bold())
        .textCase(.uppercase)
        .tracking(2)
        .foregroundStyle(.tint)

      // Title: rounded design, bold, max 2 lines, can shrink a little (Topics 4 to 7, 14, 15)
      Text(title)
        .font(.system(.title2, design: .rounded, weight: .bold))
        .lineLimit(2)
        .minimumScaleFactor(0.8)

      // Summary with comfortable line spacing and a Read more button (Topics 13, 14)
      Text(summary)
        .font(.body)
        .lineSpacing(4)
        .lineLimit(isExpanded ? nil : 3)
        .truncationMode(.tail)                       // Topic 16

      Button(isExpanded ? "Show less" : "Read more") {
        withAnimation { isExpanded.toggle() }
      }
      .font(.subheadline.bold())

      // Joined text with styled parts (Topic 18)
      Text("By \(authorName) · \(minutes) min read · \(published)")
        .font(.footnote)
        .foregroundStyle(.secondary)
        .textSelection(.enabled)                     // Topic 17

      // Markdown literal (Topic 20)
      Text("Tip: use **Markdown** for _quick_ styling.")
        .font(.footnote)
    }
    .padding()
    .frame(maxWidth: .infinity, alignment: .leading)     // Topic 3
    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
    .padding()
    .accessibilityElement(children: .combine)           // Bonus C
  }
}

#Preview("Default") { ArticleCard() }

#Preview("Big text") {                                       // Topic 21
  ArticleCard().environment(\.dynamicTypeSize, .xxxLarge)
}
