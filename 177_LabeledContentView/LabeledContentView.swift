//
//  LabeledContentView.swift
//  177_LabeledContentView
//
//  Created by Nav on 15/12/26.
//
import SwiftUI

struct LabeledContentView: View {
  var body: some View {
    VStack(spacing: 16) {
      LabeledContent("Name", value: "Nav")                    // simple text value
      LabeledContent("Version", value: "1.4.2")

      LabeledContent("Status") {                              // any view as the value
        Text("Active").foregroundStyle(.green)
      }

      LabeledContent {                                        // custom label AND value
        Image(systemName: "checkmark.seal.fill").foregroundStyle(.blue)
      } label: {
        Label("Verified", systemImage: "person")
      }
    }
    .padding()
  }
}

#Preview { LabeledContentView() }

// Output (the labels on the left, values on the right):
//   Name                            Nav
//   Version                       1.4.2
//   Status                       Active   (green)
//   👤 Verified                       ✔    (blue seal)
