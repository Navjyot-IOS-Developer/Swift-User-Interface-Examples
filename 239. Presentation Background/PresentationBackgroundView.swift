//
//  PresentationBackgroundView.swift
//  239. Presentation Background
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct PresentationBackgroundView: View {
  @State private var showSheet = false

  var body: some View {
    ZStack {
      LinearGradient(colors: [.pink, .orange, .yellow],       // something colorful behind the sheet
                     startPoint: .topLeading, endPoint: .bottomTrailing)
      .ignoresSafeArea()

      Button("Show glass sheet") { showSheet = true }
        .buttonStyle(.borderedProminent)
    }
    .sheet(isPresented: $showSheet) {
      Text("A frosted sheet")
        .font(.title2.bold())
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .presentationDetents([.medium])
        .presentationBackground(.ultraThinMaterial)         // frosted glass instead of solid white
        .presentationCornerRadius(32)                       // rounder corners
    }
  }
}

#Preview { PresentationBackgroundView() }

// Output: an orange-pink-yellow screen. Tap the button: a half-height sheet slides up.
// You can see the colors blurred through the sheet, and its top corners are very round.
