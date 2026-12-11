//
//  SafeAreaView.swift
//  128_SafeAreaView
//
//  Created by Nav on 11/12/26.
//
import SwiftUI

struct SafeAreaView: View {
  var body: some View {
    Color.blue.opacity(0.3)                             // asks for all the space it can get
      .frame(maxWidth: .infinity, maxHeight: .infinity)
      .overlay(
        Text("I stay inside the safe area")
          .font(.headline)
      )
  }
}

#Preview { SafeAreaView() }

// Output (iPhone with a notch or Dynamic Island):
//   The blue area does NOT touch the very top or the very bottom of the screen.
//   Blank strips remain under the notch and above the home indicator.
//   Those blank strips are the unsafe areas. The text is in the middle, fully visible.
