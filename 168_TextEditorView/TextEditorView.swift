//
//  TextEditorView.swift
//  168_TextEditorView
//
//  Created by Nav on 13/12/26.
//

import SwiftUI

struct TextEditorView: View {
  @State private var notes = ""

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      TextEditor(text: $notes)                        // many lines, scrolls by itself
        .frame(height: 150)                         // always give it a height
        .padding(8)
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.4)))

      Text("\(notes.count) characters")
        .font(.footnote)
        .foregroundStyle(.secondary)
    }
    .padding()
  }
}

#Preview { TextEditorView() }

// Output: a box with a thin grey border, 150 points tall. Type many lines: it scrolls.
// Under it: "37 characters" (the count changes while you type)
