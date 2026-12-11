//
//  FrameView.swift
//  121_FrameView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct FrameView: View {
    var body: some View {
      VStack(spacing: 12) {
        Text("welcome Onboard")
          .background(Color.blue.opacity(0.3))

        Text("IOS Club")
          .frame(width: 200, height: 80)
          .background(Color.blue.opacity(0.3))
      }
    }
}

#Preview {
    FrameView()
}
