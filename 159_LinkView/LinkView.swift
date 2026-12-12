//
//  LinkView.swift
//  159_LinkView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct LinkView: View {
  // URL(string:) can fail, so it returns an Optional. We open it safely with if let
  private let website = URL(string: "https://www.apple.com")
  private let email = URL(string: "mailto:support@example.com")

  var body: some View {
    VStack(spacing: 24) {
      if let website {
        Link("Visit apple.com", destination: website)         // opens Safari

        Link(destination: website) {                          // any view can be the label
          Label("Open website", systemImage: "safari")
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.blue.opacity(0.15), in: Capsule())
        }
      }

      if let email {
        Link("Email support", destination: email)             // opens the Mail app
      }
    }
  }
}

#Preview { LinkView() }

// Output:
//   Visit apple.com               <- blue text, tap: Safari opens apple.com
//   ( 🧭 Open website )          <- a pill, same result
//   Email support                 <- tap: a new email to support@example.com
