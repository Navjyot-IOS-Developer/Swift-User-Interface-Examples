//
//  ToolbarItemViiew.swift
//  219. Toolbar Item
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct ToolbarItemView: View {
  @State private var showSheet = false

  var body: some View {
    Button("New note") { showSheet = true }
      .buttonStyle(.borderedProminent)
      .sheet(isPresented: $showSheet) { NewNoteSheet() }
  }
}

struct NewNoteSheet: View {
  @Environment(\.dismiss) private var dismiss
  @State private var text = ""

  var body: some View {
    NavigationStack {
      TextEditor(text: $text)
        .padding()
        .navigationTitle("New note")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
          ToolbarItem(placement: .cancellationAction) {      // the Cancel spot
            Button("Cancel") { dismiss() }
          }
          ToolbarItem(placement: .confirmationAction) {      // the Save spot
            Button("Save") { dismiss() }
              .disabled(text.isEmpty)                    // not allowed while empty
          }
        }
    }
  }
}

#Preview { ToolbarItemView() }

// Output: a button "New note". Tap it: a sheet slides up with the title "New note",
// "Cancel" at the left and "Save" (bold, greyed out while the text is empty) at the right.
