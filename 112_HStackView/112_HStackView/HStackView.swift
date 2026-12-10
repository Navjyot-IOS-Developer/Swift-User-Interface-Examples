//
//  HStackView.swift
//  112_HStackView
//
//  Created by Nav on 10/12/26.
//
import SwiftUI

struct HStackView: View {
  var body: some View {
    HStack {                                    // children go from left to right
      Image(systemName: "bell.fill")
        .foregroundStyle(.orange)
      Text("Notifications")
      Text("3")
        .font(.caption.bold())
        .foregroundStyle(.white)
        .padding(6)
        .background(Color.red, in: Circle())
    }
  }
}

#Preview { HStackView() }

// Output (in the middle of the screen):
//   🔔 Notifications (3)     <- bell, text, and a small red circle with 3
