//  BackgroundDemo.swift
//  049_BackgroundDemo
//  Created by Nav on 05/12/26.
import SwiftUI

struct BackgroundDemo: View {
    var body: some View {
      VStack(spacing: 18) {

        // 1. A plan color behind the view
        Text("plain Color")
          .padding()
          .background(Color.yellow)

        // 2. A style inside a shape: rounded corners without clipping
        Text("In a shape")
          .padding()
          .background(
            Color.blue.opacity(0.2),
            in: RoundedRectangle(cornerRadius: 12))

        // 3. A capsule great for tags and button
        Text("Capsule")
          .foregroundStyle(.white)
          .padding(.horizontal, 20)
          .padding(.vertical, 8)
          .background(Color.indigo, in: Capsule())

        // 4. Any view as a background, using a closure
        Text("View as background")
          .padding(24)
          .background {
            ZStack {
              RoundedRectangle(cornerRadius: 16).fill(Color.mint.opacity(0.3))
              Image(systemName: "leaf.fill")
                .font(.system(size: 60))
                .foregroundStyle(.green.opacity(0.25))
            }
          }

        // 5. Background + border: use overlay for the border line
        Text("with border")
          .padding()
          .background(Color.white, in: RoundedRectangle(cornerRadius: 12))
          .overlay(
            RoundedRectangle(cornerRadius: 12)
              .stroke(Color.gray.opacity(0.4), lineWidth: 1))
      }
      .padding()
    }
}
#Preview {
    BackgroundDemo()
}
