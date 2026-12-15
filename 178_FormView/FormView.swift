//
//  FormView.swift
//  178_FormView
//
//  Created by Nav on 15/12/26.
//

import SwiftUI

struct FormView: View {
  @State private var name = ""
  @State private var notifications = true

  var body: some View {
    NavigationStack {
      Form {                                          // the Settings-app look
        TextField("Name", text: $name)
        Toggle("Notifications", isOn: $notifications)
        Button("Save") { print("Saved \(name)") }
      }
      .navigationTitle("Profile")
    }
  }
}

#Preview { FormView() }

// Output: a screen titled "Profile" with a light grey background and one white rounded group:
//   Name  ............
//   Notifications        (switch)
//   Save                 (blue text)
// A `TextField` in a Form needs no `.roundedBorder`. The Form already draws the row.
