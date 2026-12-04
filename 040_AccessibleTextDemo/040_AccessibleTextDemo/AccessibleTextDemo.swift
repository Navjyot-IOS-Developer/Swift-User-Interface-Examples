//
//  AccessibleTextDemo.swift
//  040_AccessibleTextDemo
//
//  Created by Nav on 04/12/26.
//

import SwiftUI

struct AccessibleTextDemo: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {

      // 1. Mark title as headers: VoiceOver users can jump from header to headers
      Text("Account")
        .font(.largeTitle.bold())
        .accessibilityAddTraits(.isHeader)

      // 2. Give a clearer spoken label when the visible text is short or unclear
      Text("$99")
        .font(.title2.bold())
        .accessibilityLabel("Price: 99 dollars")

      // 3. Combine icon + text so VoiceOver reads one thing, not two
      HStack {
        Image(systemName: "star.fill").foregroundStyle(.yellow)
        Text("4.5")
      }
      .accessibilityElement(children: .combine)
      .accessibilityLabel("Rated 4.5 out of 5 stars")

      // 4. Hide decorations that mean nothing when spoken
      Text("$")
        .accessibilityHidden(true)

      // 5. Do not rely on color alone: add words or an icon
      Label("Payment failed", systemImage: "exclamationmark.traingle.fill")
        .foregroundStyle(.red)
    }
    .padding()
  }
}

#Preview {
    AccessibleTextDemo()
}
