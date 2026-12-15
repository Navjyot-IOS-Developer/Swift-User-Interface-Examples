//
//  FocusStateView.swift
//  185_FocusedStateView
//
//  Created by Nav on 15/12/26.
//

import SwiftUI

struct FocusStateView: View {
  enum Field { case name, email }                        // one case for each field

  @State private var name = ""
  @State private var email = ""
  @FocusState private var focusedField: Field?           // nil means "no field is active"

  private var focusText: String {
    switch focusedField {
    case .name:  return "name"
    case .email: return "email"
    case nil:    return "none"
    }
  }

  var body: some View {
    VStack(spacing: 16) {
      TextField("Name", text: $name)
        .textFieldStyle(.roundedBorder)
        .focused($focusedField, equals: .name)     // connect this field to the .name case

      TextField("Email", text: $email)
        .textFieldStyle(.roundedBorder)
        .focused($focusedField, equals: .email)

      HStack {
        Button("Focus name") { focusedField = .name }       // move the cursor by code
        Button("Focus email") { focusedField = .email }
        Button("Hide keyboard") { focusedField = nil }
      }
      .buttonStyle(.bordered)

      Text("Active field: \(focusText)").font(.footnote)
    }
    .padding()
    .onAppear { focusedField = .name }                 // start with the name field active
  }
}

#Preview { FocusStateView() }

// Output: two fields. The name field is active at the start, with the keyboard open.
//   Tap "Focus email": the cursor jumps to the email field.
//   Tap "Hide keyboard": the keyboard closes.
//   The text under the buttons always shows: name, email or none.
