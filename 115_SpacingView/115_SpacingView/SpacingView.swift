//
//  SpacingView.swift
//  115_SpacingView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct SpacingView: View {
    var body: some View {
      HStack(alignment: .top, spacing: 30) {

        VStack(spacing: 0) {
          Text("0").font(.caption)
          Color.blue.frame(width: 60, height: 30)
          Color.blue.opacity(0.6).frame(width: 60, height: 30)
          Color.blue.opacity(0.3).frame(width: 60, height: 30)
        }
        VStack {
          Text("dfault").font(.caption)
          Color.green.frame(width: 60, height: 30)
          Color.blue.opacity(0.6).frame(width: 60, height: 30)
          Color.blue.opacity(0.3).frame(width: 60, height: 30)
        }

        VStack(spacing: 24) {
          Text("24").font(.caption)
          Color.orange.frame(width: 60, height: 30)
          Color.orange.opacity(0.6).frame(width: 60, height: 30)
          Color.orange.opacity(0.3).frame(width: 0.3, height: 30)
        }
      }
      .padding()
    }
}

#Preview {
    SpacingView()
}
