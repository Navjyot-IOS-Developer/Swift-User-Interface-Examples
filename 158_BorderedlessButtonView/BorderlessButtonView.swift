//
//  BorderlessButtonView.swift
//  158_BorderedlessButtonView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct BorderlessButtonView: View {
  var body: some View {
    VStack(spacing: 16) {
      Button("Log in") { }
        .buttonStyle(.borderedProminent)         // the MAIN action
        .controlSize(.large)

      Button("Forgot password?") { }               // a quiet, secondary action
        .buttonStyle(.borderless)
        .font(.footnote)

      Button("Skip for now") { }
        .buttonStyle(.borderless)
        .tint(.gray)                             // quieter color
    }
    .padding()
  }
}

#Preview { BorderlessButtonView() }

// Output:
//   [ Log in ]               a big solid blue button
//   Forgot password?         small blue text
//   Skip for now             grey text
