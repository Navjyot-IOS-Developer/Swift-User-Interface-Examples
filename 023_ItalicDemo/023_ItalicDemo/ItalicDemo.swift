//
//  ItalicDemo.swift
//  023_ItalicDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct ItalicDemo: View {
  @State private var isQuote = false

    var body: some View {
      VStack(spacing: 14) {

        Text("This is italic")
          .italic()
        Text("Italic inside a font")
          .font(.title3.italic())
        Text("Italic only when it is a quote")
          .italic(isQuote)
        Toggle("Is quote", isOn: $isQuote)

        // 4. Real use: a quote with its author
        VStack(alignment: .leading) {
          Text("\"Simplicity is the ultimate sophistication.\"")
            .italic()
          Text("Leonardo da vinci (attributed)")
            .font(.caption)
            .foregroundStyle(.secondary)
        }
      }
      .padding()
    }
}

#Preview {
    ItalicDemo()
}
