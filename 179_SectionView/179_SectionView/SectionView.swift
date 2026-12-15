//
//  SectionView.swift
//  179_SectionView
//
//  Created by Nav on 15/12/26.
//

import SwiftUI

struct SectionView: View {
  @State private var email = ""
  @State private var password = ""
  @State private var marketing = false

  var body: some View {
    Form {
      Section("Account") {                            // a header as a simple text
        TextField("Email", text: $email)
        SecureField("Password", text: $password)
      }

      Section {                                       // header and footer with their own views
        Toggle("Send me offers", isOn: $marketing)
      } header: {
        Text("Preferences")
      } footer: {
        Text("You can change this at any time.")
      }
    }
  }
}

#Preview { SectionView() }

// Output: two white groups on a grey background:
//   ACCOUNT                         <- small grey header above the first group
//   Email / Password
//   PREFERENCES
//   Send me offers   (switch)
//   You can change this at any time.   <- small grey footer under the second group
