//
//  UnderlineDemo.swift
//  025_UnderlineDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct UnderlineDemo: View {
  @State private var selectedTab = "Home"

  var body: some View {
    VStack(alignment: .leading, spacing: 14) {

      Text("Simple underline").underline()    // 1. default
      Text("Blue underline").underline(true, color: .blue) // 2. color
      Text("Dashed red underline").underline(true, pattern: .dash, color: .red)
      Text("Dash dot underline").underline(true, pattern: .dashDot, color: .green)

      // 4. real use: the selected tab gets an underline bool version
      HStack(spacing: 24) {
        ForEach(["Home", "Search", "Profile"], id: \.self) { tab in
          Text(tab)
            .bold(selectedTab == tab) // selected = bold
            .underline(selectedTab == tab)
            .onTapGesture {selectedTab = tab }
        }
      }
    }
    .padding()
  }
}
#Preview {
    UnderlineDemo()
}
