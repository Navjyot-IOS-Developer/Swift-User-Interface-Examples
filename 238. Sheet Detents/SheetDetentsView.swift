//
//  SheetDetentsView.swift
//  238. Sheet Detents
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct SheetDetentsView: View {
  @State private var showSheet = false
  @State private var detent = PresentationDetent.medium         // the current height

  var body: some View {
    Button("Show resizable sheet") { showSheet = true }
      .buttonStyle(.borderedProminent)
      .sheet(isPresented: $showSheet) {
        VStack(spacing: 12) {
          Text("Drag me up and down").font(.title2.bold())
          Text("Current: \(String(describing: detent))")
            .foregroundStyle(.secondary)
          Spacer()
        }
        .padding(.top, 30)
        .presentationDetents([.fraction(0.25), .medium, .large],   // 3 stopping heights
                             selection: $detent)                  // and we can read the current one
      }
  }
}

#Preview { SheetDetentsView() }

// Output: tap the button: a sheet opens at medium height. Drag it down to a small quarter-height
// panel, or up to full height. The text shows the current detent.
// Without presentationDetents, a sheet is always full height.
