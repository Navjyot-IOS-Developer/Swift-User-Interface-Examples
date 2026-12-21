//
//  PresentationModesView.swift
//  245. Presentation Modes
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct PresentationModesView: View {
  @State private var showSheet = false

    var body: some View {
      Button("Open sheet") { showSheet = true }
        .buttonStyle(.borderedProminent)
        .sheet(isPresented: $showSheet) { LegacyDismissSheet() }
    }
}
struct LegacyDismissSheet: View {
  @Environment(\.presentationMode) private var presentationMode
  @Environment(\.isPresented) private var isPresented

  var body: some View {
    VStack(spacing: 16) {
      Text(isPresented ? "I am presented" : "I am not presented")
      Button("Close (old way)") {
        presentationMode.wrappedValue.dismiss()
      }
      .buttonStyle(.bordered)
    }
    .padding()
  }
}

#Preview {
    PresentationModesView()
}
