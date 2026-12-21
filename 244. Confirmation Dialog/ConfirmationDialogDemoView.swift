//
//  ConfirmationDialogDemoView.swift
//  244. Confirmation Dialog
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct ConfirmationDialogDemoView: View {
  @State private var showShare = false
  @State private var showDelete = false
  @State private var message = "Choose an action"

  var body: some View {
    VStack(spacing: 20) {
      Text(message).font(.headline)

      Button("Share photo") { showShare = true }
        .confirmationDialog("Share this photo", isPresented: $showShare,
                            titleVisibility: .visible) {            // many choices
          Button("Message") { message = "Shared by message" }
          Button("Email") { message = "Shared by email" }
          Button("Save to Files") { message = "Saved to Files" }
          Button("Cancel", role: .cancel) { }
        }

      Button("Delete photo", role: .destructive) { showDelete = true }
        .confirmationDialog("Delete photo?", isPresented: $showDelete,
                            titleVisibility: .visible) {            // a risky action
          Button("Delete", role: .destructive) { message = "Photo deleted" }
        } message: {
          Text("This cannot be undone.")
        }
    }
    .buttonStyle(.bordered)
    .padding()
  }
}

#Preview { ConfirmationDialogDemoView() }

// Output: two buttons.
//   "Share photo": a list slides up: Message / Email / Save to Files and a separate Cancel.
//   "Delete photo": a dialog with the message and a red [Delete]. A Cancel button is added for you.
