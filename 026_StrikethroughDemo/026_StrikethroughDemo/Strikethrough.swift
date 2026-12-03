//
//  Strikethrough.swift
//  026_StrikethroughDemo
//
//  Created by Nav on 03/12/26.
//

import SwiftUI

struct Strikethrough: View {
  @State private var isDone = false

    var body: some View {
      VStack(alignment: .leading, spacing: 16) {
        Text("Simple strikethrough").strikethrough()
        Text("Red line through").strikethrough(true, color: .red)
        Text("Dashed line").strikethrough(true, pattern: .dash)

        // 4. Real use a sale price
        HStack(spacing: 8) {
          Text("$120")
            .strikethrough()
            .foregroundStyle(.secondary)
          Text("$89")
            .bold()
            .foregroundStyle(.green)
        }
        // 5. Real use: a to do item that gets crossed out when it is done
        HStack {
          Image(systemName: isDone ? "checkmark.circle.fill": "circle")
            .onTapGesture { isDone.toggle() }
          Text("Finish tutorial (05)")
            .strikethrough(isDone)
            .foregroundStyle(isDone ? Color.secondary : Color.primary)
        }
      }
      .padding()

    }
}

#Preview {
    Strikethrough()
}
