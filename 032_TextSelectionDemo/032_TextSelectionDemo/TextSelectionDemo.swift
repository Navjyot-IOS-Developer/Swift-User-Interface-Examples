//
//  TextSelectionDemo.swift
//  032_TextSelectionDemo
//
//  Created by Nav on 03/12/26.
//

import SwiftUI

struct TextSelectionDemo: View {
  private let referralCode = "NAV-2026-XYZ"
  @State private var copied = false

    var body: some View {
      VStack(alignment: .leading, spacing: 16) {

        // 1. Normal text cannot be selected
        Text("You cannot select me")

        // 2 Selectable text: long press to select and copy
        Text("order ID: A-10293")
          .textSelection(.enabled)

        // 3. Real use: a code with Copy button and a share button
        HStack {
          Text(referralCode)
            .font(.system(.title3, design: .monospaced))
            .textSelection(.enabled)

          Button(copied ? "Copied!" : "Copy") {
            UIPasteboard.general.string = referralCode
            copied = true

          }
          .buttonStyle(.bordered)

          ShareLink(item: referralCode) 
        }
      }
      .padding()
    }
}

#Preview {
    TextSelectionDemo()
}
