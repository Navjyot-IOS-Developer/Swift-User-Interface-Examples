//
//  DismissActionView.swift
//  246. Dismiss Environment Action
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct DismissActionView: View {
  @State private var showSheet = false

  var body: some View {
    Button("Open save sheet") { showSheet = true }
      .buttonStyle(.borderedProminent)
      .sheet(isPresented: $showSheet) { SaveSheet() }
  }
}

struct SaveSheet: View {
  @Environment(\.dismiss) private var dismiss                       // the "close me" action
  @State private var isSaving = false

  var body: some View {
    VStack(spacing: 20) {
      if isSaving {
        ProgressView("Saving...")
      } else {
        Button("Save and close") {
          Task {
            isSaving = true
            try? await Task.sleep(for: .seconds(1))        // pretend to save
            dismiss()                                      // close AFTER the work is done
          }
        }
        .buttonStyle(.borderedProminent)

        Button("Just close") { dismiss() }                     // close right now
      }
    }
    .padding()
    .presentationDetents([.medium])
  }
}

#Preview { DismissActionView() }

// Output: open the sheet. [Save and close]: a spinner "Saving..." for one second, then the sheet closes.
// [Just close]: the sheet closes at once.
