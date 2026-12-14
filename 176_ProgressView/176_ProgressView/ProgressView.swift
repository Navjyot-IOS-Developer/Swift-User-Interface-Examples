//
//  ProgressView.swift
//  176_ProgressView
//
//  Created by Nav on 14/12/26.
//

import SwiftUI

struct ProgressViewView: View {
  @State private var progress = 0.3

  var body: some View {
    VStack(spacing: 24) {
      ProgressView()                                           // 1. a spinner, no end in sight

      ProgressView("Loading...")                               // 2. a spinner with a label

      ProgressView("Downloading", value: progress, total: 1.0) // 3. a bar: 0.3 of 1.0 done

      ProgressView(value: progress)                            // 4. a green bar
        .tint(.green)

      Button("Add 10%") {
        progress = min(progress + 0.1, 1.0)                  // never go above 100%
      }
      .buttonStyle(.bordered)
    }
    .padding()
  }
}

#Preview { ProgressViewView() }

// Output:
//   (spinning wheel)
//   (spinning wheel) Loading...
//   Downloading
//   [======--------------]        <- 30% filled, grows when you tap Add 10%
//   [======--------------]        <- a green bar
