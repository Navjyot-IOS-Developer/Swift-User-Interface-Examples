//
//  ConfirmationDialogView.swift
//  164_ConfirmationDialogView
//
//  Created by Nav on 13/12/26.
//
import SwiftUI

struct ConfirmationDialogView: View {
  @State private var showDialog = false
  @State private var status = "Account active"

  var body: some View {
    VStack(spacing: 24) {
      Text(status).font(.headline)

      Button("Delete account", role: .destructive) {
        showDialog = true                                    // only OPENS the dialog
      }
      .buttonStyle(.bordered)
      .confirmationDialog("Delete your account?",
                          isPresented: $showDialog,
                          titleVisibility: .visible) {
        Button("Delete account", role: .destructive) {       // the real action
          status = "Account deleted"
        }
        Button("Cancel", role: .cancel) { }                  // closes the dialog
      } message: {
        Text("This cannot be undone.")
      }
    }
  }
}

#Preview { ConfirmationDialogView() }

// Output:
//   Account active
//   [ Delete account ]  (red)   <- tap: a sheet slides up from the bottom:
//       Delete your account?
//       This cannot be undone.
//       [ Delete account ] (red)
//       [ Cancel ]
//   Tap Delete account: the text becomes "Account deleted".
