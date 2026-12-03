//
//  LineLimitDemo.swift
//  029_LineLimitDemo
//
//  Created by Nav on 03/12/26.
//

import SwiftUI

struct LineLimitDemo: View {
  @State private var isExpanded = false

  private let longText = "Swift UI is a modern framework apps on every Apple device. You describe how your screen should look, and swiftUI keeps it up to date. It saves lot of time"

    var body: some View {
      VStack(alignment: .leading, spacing: 16) {

        Text(longText).lineLimit(1)
        Text(longText).lineLimit(2)
        Text(longText).lineLimit(2...4)

        // 4. reservation always keeps room for 3 lines, even if the text is short
        Text("Short text")
          .lineLimit(3, reservesSpace: true)
          .background(Color.yellow.opacity(0.3))

        // 5. Read more: nil means no limit
        Text(longText)
          .lineLimit(isExpanded ? nil : 3)
        Button(isExpanded ? "Show less" : "Read more") {
          withAnimation { isExpanded.toggle() }
        }
        .font(.subheadline)
      }
      .padding()

    }
}

#Preview {
    LineLimitDemo()
}
