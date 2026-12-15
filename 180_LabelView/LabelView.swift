//
//  LabelView.swift
//  180_LabelView
//
//  Created by Nav on 15/12/26.
//

import SwiftUI

struct LabelView: View {
    var body: some View {
      Form {
        Section("Settings") {
          Label("Wi-Fi", systemImage: "wifi")     // icon and text
          Label("Bluetooth", systemImage: "wave.3.right")

          Label {
            Text("Battery")
          } icon: {
            Image(systemName: "battery.100").foregroundStyle(.green)
          }
          Label("Hidden title", systemImage: "gearshape") // icon only

        }
      }
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    LabelView()
}
