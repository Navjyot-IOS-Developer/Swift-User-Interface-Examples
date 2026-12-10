//
//  EllipseView.swift
//  095_EllipseView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct EllipseView: View {
  var body: some View {
    VStack(spacing: 20) {
      Ellipse()                                   // a wide oval
        .fill(Color.orange)
        .frame(width: 200, height: 90)

      Ellipse()                                   // a soft shadow under an object
        .fill(Color.black.opacity(0.2))
        .frame(width: 120, height: 16)
    }
    .padding()
  }
}

#Preview { EllipseView() }

// Output: an orange oval and a small flat grey oval (like a shadow).
