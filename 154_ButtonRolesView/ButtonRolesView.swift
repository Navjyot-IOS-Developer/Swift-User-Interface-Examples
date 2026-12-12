//
//  ButtonRolesView.swift
//  154_ButtonRolesView
//
//  Created by Nav on 12/12/26.
//
import SwiftUI

struct ButtonRolesView: View {
  @State private var message = "Please select options below"

  var body: some View {
    VStack(spacing: 16) {
      Text(message).font(.headline)

      HStack(spacing: 12) {
        Button("Save") { message = "Saved" }                       // normal (no role)

        Button("Delete", role: .destructive) {                     // shown in RED
          message = "Deleted"
        }

        Button("Cancel", role: .cancel) {                          // the "back out" action
          message = "Cancelled"
        }
      }
      .buttonStyle(.bordered)
    }
    .padding()
  }
}

#Preview { ButtonRolesView() }

// Output:
//   Choose an action
//   [ Save ]   [ Delete ] (red)   [ Cancel ]
//   In alerts, menus and dialogs, the system also puts Cancel in the right place for you
//   and VoiceOver announces a destructive action as such.
