//
//  KeyboardTypesView.swift
//  183_KeyboardTypesView
//
//  Created by Nav on 15/12/26.
//

import SwiftUI

struct KeyboardTypesView: View {
  @State private var email = ""
  @State private var age = ""
  @State private var price = ""
  @State private var phone = ""
  @State private var website = ""

  var body: some View {
    Form {
      TextField("Email", text: $email)
        .keyboardType(.emailAddress)
        .textInputAutocapitalization(.never)         // no capital letter at the start
        .autocorrectionDisabled()                    // no "fixing" of the address
        .textContentType(.emailAddress)              // offers the saved email

      TextField("Age", text: $age).keyboardType(.numberPad)
      TextField("Price", text: $price).keyboardType(.decimalPad)

      TextField("Phone", text: $phone)
        .keyboardType(.phonePad)
        .textContentType(.telephoneNumber)

      TextField("Website", text: $website)
        .keyboardType(.URL)
        .textInputAutocapitalization(.never)
    }
  }
}

#Preview { KeyboardTypesView() }

// Output (on a device or the simulator):
//   Email:   a keyboard with @ and . next to the letters, no automatic capital letter
//   Age:     a number pad (0 to 9 only)
//   Price:   a number pad with a decimal point
//   Phone:   a phone keypad
//   Website: a keyboard with a .com key and a slash
