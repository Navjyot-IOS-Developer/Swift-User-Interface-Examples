//
//  ForegroundColorDemo.swift
//  027_ForegroundColorDemo
//
//  Created by Nav on 03/12/26.
//

import SwiftUI

struct ForegroundColorDemo: View {
    var body: some View {
      VStack(alignment: .leading, spacing: 10) {

        // 1. Named colors
        Text("Red text").foregroundStyle(.red)
        Text("Blue text").foregroundStyle(.blue)

        // 2. Your own color from number 0 to 1
        Text("Custome color")
          .foregroundStyle(Color(red: 0.2, green: 0.5, blue: 0.9))

        // 3. Semantic styles: they adapt to light and dark mode
        Text("Primary (main text)").foregroundStyle(.primary)
        Text("Secondary (less important)").foregroundStyle(.secondary)
        Text("Tertiary (even lighter)").foregroundStyle(.tertiary)
        Text("Quaternary (vary light)").foregroundStyle(.quaternary)

        // 4. The app accent tint color
        Text("Tint color").foregroundStyle(.tint)

        // 5.A gradient as text color
        Text("gradient text")
          .font(.largeTitle.bold())
          .foregroundStyle(
            LinearGradient(
              colors: [.blue, .purple],
              startPoint: .leading,
              endPoint: .trailing)
            )

        // 6. Real use: status text that changes color
        let isOnline = true
        Text(isOnline ? "Online" : "Offline")
          .foregroundStyle(isOnline ? Color.green : Color.red)
      }

    }
}

#Preview {
    ForegroundColorDemo()
}
