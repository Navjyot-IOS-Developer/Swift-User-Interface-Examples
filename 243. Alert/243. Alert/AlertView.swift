//
//  AlertView.swift
//  243. Alert
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct AlertView: View {
  @State private var showInfo = false
  @State private var showDelete = false
  @State private var showRename = false
  @State private var name = "My note"
  @State private var message = "Nothing happened yet"

    var body: some View {
      VStack(spacing: 18) {
        Text(message).font(.headline)

        Button("Show info") { showInfo = true }
          .alert("Update available", isPresented: $showInfo) {
            Button("Ok") { }
          } message: {
            Text("Version 2.0 is ready to install.")
          }
        Button("Delete note", role: .destructive) { showDelete = true }
          .alert("Delete this note ?", isPresented: $showDelete) {
            Button("Delete", role: .destructive) { message = "Note deleted" }
            Button("Cancel", role: .cancel) { }
          } message: {
            Text("This cannot be undone")
          }
        Button("Rename") { showRename = true }
          .alert("Rename", isPresented: $showRename) {
            TextField("Name", text: $name)
            Button("Save") { message = "Renamed to \(name)"}
            Button("Cancel", role: .cancel) { }
          }
      }
      .buttonStyle(.bordered)
      .padding()
      
    }
}

#Preview {
    AlertView()
}
