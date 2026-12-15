//
//  ValidationView.swift
//  182_ValidationView
//
//  Created by Nav on 15/12/26.
//
import SwiftUI

struct ValidationView: View {
  @State private var email = ""
  @State private var password = ""

  // The rules: small, named, easy to read
  private var isEmailValid: Bool { email.contains("@") && email.contains(".") }
  private var isPasswordValid: Bool { password.count >= 8 }
  private var isFormValid: Bool { isEmailValid && isPasswordValid }

  var body: some View {
    Form {
      Section {
        TextField("Email", text: $email)
          .textInputAutocapitalization(.never)
          .keyboardType(.emailAddress)
        if !email.isEmpty && !isEmailValid {               // show the error only after typing
          Text("Enter a valid email").font(.caption).foregroundStyle(.red)
        }

        SecureField("Password (8+ characters)", text: $password)
        if !password.isEmpty && !isPasswordValid {
          Text("Use at least 8 characters").font(.caption).foregroundStyle(.red)
        }
      }

      Section {
        Button("Create account") { print("Account created") }
          .disabled(!isFormValid)                        // greyed out until everything is valid
      }
    }
  }
}

#Preview { ValidationView() }

// Output:
//   Start:               empty fields, no errors, [Create account] greyed out
//   Type "nav":          "Enter a valid email" (red)
//   Type "nav@mail.com": the error disappears
//   Password "abc":      "Use at least 8 characters" (red).  Type 8 or more: the error disappears
//   When both are valid: [Create account] becomes active
