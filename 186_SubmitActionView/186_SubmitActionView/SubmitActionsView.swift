//
//  SubmitActionsView.swift
//  186_SubmitActionView
//
//  Created by Nav on 15/12/26.
//

import SwiftUI

struct SubmitActionsView: View {
  @State private var query = ""
  @State private var result = "No search yet"

  var body: some View {
    VStack(spacing: 16) {
      TextField("Search products", text: $query)
        .textFieldStyle(.roundedBorder)
        .submitLabel(.search)                           // the return key now says "Search"
        .onSubmit {                                     // runs when the return key is pressed
          result = "Searching for \(query)..."
        }

      Text(result).foregroundStyle(.secondary)
    }
    .padding()
  }
}

#Preview { SubmitActionsView() }

// Output: a search box. Type "backpack" and press the blue Search key on the keyboard:
//   "Searching for backpack..." appears under the field.
