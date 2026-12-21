//
//  InteractiveDismissalView().swift
//  249. Interactive Dismissal
//
//  Created by Nav on 21/12/26.
//
import SwiftUI

struct InteractiveDismissView: View {
  @State private var showEditor = false

  var body: some View {
    Button("New note") { showEditor = true }
      .buttonStyle(.borderedProminent)
      .sheet(isPresented: $showEditor) { NoteEditorSheet() }
  }
}

struct NoteEditorSheet: View {
  @Environment(\.dismiss) private var dismiss
  @State private var text = ""
  @State private var askDiscard = false

  var body: some View {
    NavigationStack {
      TextEditor(text: $text)
        .padding()
        .navigationTitle("New note")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
          ToolbarItem(placement: .cancellationAction) {
            Button("Cancel") {
              if text.isEmpty { dismiss() }              // nothing to lose: just close
              else { askDiscard = true }                 // unsaved text: ask first
            }
          }
          ToolbarItem(placement: .confirmationAction) {
            Button("Save") { dismiss() }.disabled(text.isEmpty)
          }
        }
        .confirmationDialog("Discard changes?", isPresented: $askDiscard,
                            titleVisibility: .visible) {
          Button("Discard", role: .destructive) { dismiss() }
          Button("Keep editing", role: .cancel) { }
        }
    }
    .interactiveDismissDisabled(!text.isEmpty)                     // block the swipe while there is text
  }
}

#Preview { InteractiveDismissView() }

// Output: tap [New note]. With an empty editor you can swipe the sheet down to close it.
//   Type some text: swiping down now does NOT close the sheet (it bounces back).
//   Tap Cancel: "Discard changes?" with [Discard] (red) and [Keep editing].
//   Tap Save: the sheet closes.
