//
//  SheetBasicsView.swift
//  236. SheetBasicsView
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct SheetBasicsView: View {
  @State private var showSheet = false                       // true = the sheet is open

  var body: some View {
    Button("Show sheet") { showSheet = true }              // open it by changing the state
      .buttonStyle(.borderedProminent)
      .sheet(isPresented: $showSheet) {                  // what to show
        WelcomeSheet()
      }
  }
}

struct WelcomeSheet: View {
  @Environment(\.dismiss) private var dismiss                // closes the sheet (Topic 11)

  var body: some View {
    VStack(spacing: 16) {
      Text("Welcome!").font(.largeTitle.bold())
      Text("This is a sheet.")
      Button("Close") { dismiss() }
        .buttonStyle(.bordered)
    }
    .padding()
  }
}

#Preview { SheetBasicsView() }

// Output: a [Show sheet] button. Tap it: a white card slides up from the bottom with
// "Welcome!", "This is a sheet." and a [Close] button. The screen behind is dimmed.
// Tap Close, or swipe the card down: it disappears and showSheet becomes false again.
