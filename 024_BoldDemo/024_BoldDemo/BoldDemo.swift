//
//  BoldDemo.swift
//  024_BoldDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct BoldDemo: View {
  @State private var isUnread = true

    var body: some View {
      VStack(alignment: .leading, spacing: 14) {
        Text("Simple bold").bold() // 1. quick
        Text("Weight bold").fontWeight(.bold)
        Text("Bold in the font").font(.title3.bold())
        Text("Bold when unread").bold(isUnread)

        Toggle("Unread message", isOn: $isUnread)

        // 5. Real use: a product row
        HStack {
          Text("Wireless Headphones")
          Spacer()
          Text("$99").bold()
        }
      }
      .padding()
    }
}

#Preview {
    BoldDemo()
}
