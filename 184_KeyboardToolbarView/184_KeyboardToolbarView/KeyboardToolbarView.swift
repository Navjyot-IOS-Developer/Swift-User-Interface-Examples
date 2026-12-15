//
//  KeyboardToolbarView.swift
//  184_KeyboardToolbarView
//
//  Created by Nav on 15/12/26.
//
import SwiftUI

struct KeyboardToolbarView: View {
  @State private var amount = ""
  @FocusState private var isFocused: Bool                // lets us close the keyboard (Topic 20)

  var body: some View {
    NavigationStack {
      Form {
        TextField("Amount", text: $amount)
          .keyboardType(.decimalPad)             // this keyboard has no return key
          .focused($isFocused)
      }
      .navigationTitle("Payment")
      .toolbar {
        ToolbarItemGroup(placement: .keyboard) {   // the bar above the keyboard
          Button("Clear") { amount = "" }
          Spacer()                               // pushes Done to the right
          Button("Done") { isFocused = false }   // closes the keyboard
        }
      }
    }
  }
}

#Preview { KeyboardToolbarView() }

// Output (tap the field on a device or the simulator):
//   The number keyboard opens. Above it a bar shows:  Clear ............ Done
//   Tap Clear: the text is removed.  Tap Done: the keyboard closes.
