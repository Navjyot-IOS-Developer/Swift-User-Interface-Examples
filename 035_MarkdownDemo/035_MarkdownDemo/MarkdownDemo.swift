
import SwiftUI

struct MarkdownDemo: View {
  // A String VARIABLE is shown exactly as it is (no Markdown)
  private let markdownString = "This is **bold**, *italic* and ~~crossed~~."

  var body: some View {
    VStack(alignment: .leading, spacing: 14) {

      // 1. A string LITERAL is read as Markdown automatically
      Text("This is **bold**, *italic* and ~~crossed~~.")

      // 2. Code and links
      Text("Use `print()` and read the [Apple docs](https://developer.apple.com).")

      // 3. A String variable: stars are shown as they are
      Text(markdownString)

      // 4. Wrap the variable in LocalizedStringKey to turn Markdown ON
      Text(LocalizedStringKey(markdownString))

      // 5. verbatim turns Markdown OFF on purpose
      Text(verbatim: "**no style here**")

      // 6. AttributedString(markdown:) gives you more control (and can fail, so try?)
      if let attributed = try? AttributedString(
        markdown: "Line one\nLine two with **bold**",
        options: AttributedString.MarkdownParsingOptions(
          interpretedSyntax: .inlineOnlyPreservingWhitespace)   // keep the new line
      ) {
        Text(attributed)
      }
    }
    .padding()
  }
}

#Preview { MarkdownDemo() }


