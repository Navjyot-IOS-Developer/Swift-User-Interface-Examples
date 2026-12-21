//
//  SheetPresentationView.swift
//  237. Sheet Presentation
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct SheetPresentationView: View {
  @State private var showSheet = false
  @State private var message = "No sheet shown yet"

  var body: some View {
    VStack(spacing: 20) {
      Text(message).font(.headline)

      Button("Open sheet") { showSheet = true }
        .buttonStyle(.borderedProminent)
    }
    .sheet(isPresented: $showSheet, onDismiss: {
      message = "The sheet was closed"                    // runs AFTER the sheet is gone
    }) {
      Text("Swipe me down")
        .font(.title2)
        .padding()
    }
  }
}

#Preview { SheetPresentationView() }

// Output: "No sheet shown yet" and an [Open sheet] button.
//   Open the sheet and swipe it down: the text above changes to "The sheet was closed".
