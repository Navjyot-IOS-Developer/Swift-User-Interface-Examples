import SwiftUI

struct TruncationDemo: View {
  private let fileName = "Quarterly_Financial_Report_2026_Final.pdf"

  var body: some View {
    VStack(alignment: .leading, spacing: 16) {

      Text(fileName)
        .lineLimit(1)
        .truncationMode(.tail)                     // 1. cut at the end (default)
        .frame(width: 220, alignment: .leading)

      Text(fileName)
        .lineLimit(1)
        .truncationMode(.middle)                   // 2. cut in the middle
        .frame(width: 220, alignment: .leading)

      Text(fileName)
        .lineLimit(1)
        .truncationMode(.head)                     // 3. cut at the start
        .frame(width: 220, alignment: .leading)

      // 4. allowsTightening: squeeze letters a tiny bit before cutting
      Text("A title that is just slightly too long")
        .lineLimit(1)
        .allowsTightening(true)
        .frame(width: 220, alignment: .leading)
    }
    .padding()
  }
}

#Preview {
  TruncationDemo()
}

