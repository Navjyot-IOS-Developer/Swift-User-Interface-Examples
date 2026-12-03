import SwiftUI

struct AttributedStringDemo: View {

  // 1. Style parts of a sentence by finding them
  private var styled: AttributedString {
    var text = AttributedString("Learn SwiftUI with Nav and build real apps")

    if let range = text.range(of: "SwiftUI") {           // range(of:) is Optional
      text[range].font = Font.title3.bold()
      text[range].foregroundColor = Color.blue
    }
    if let range = text.range(of: "Nav") {
      text[range].underlineStyle = .single
      text[range].link = URL(string: "https://developer.apple.com/xcode/swiftui/")  // tappable
    }
    if let range = text.range(of: "real apps") {
      text[range].backgroundColor = Color.yellow.opacity(0.4)   // highlight
    }
    return text
  }

  // 2. Build a styled message piece by piece and join the pieces with +
  private var warning: AttributedString {
    var label = AttributedString("Warning: ")
    label.font = Font.body.bold()
    label.foregroundColor = Color.red

    let message = AttributedString("check your internet connection.")
    return label + message
  }

  // 3. Real use: highlight the word the user searched for
  private func highlighted(_ full: String, search: String) -> AttributedString {
    var result = AttributedString(full)
    if let range = result.range(of: search, options: .caseInsensitive) {
      result[range].backgroundColor = Color.yellow
      result[range].font = Font.body.bold()
    }
    return result
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 20) {
      Text(styled)
      Text(warning)
      Text(highlighted("SwiftUI is fun to learn", search: "fun"))
    }
    .padding()
  }
}

#Preview {
  AttributedStringDemo()
}
