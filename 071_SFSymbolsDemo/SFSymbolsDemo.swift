//
//  SFSymbolsDemo.swift
//  071_SFSymbolsDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI

struct SFSymbolsDemo: View {
  @State private var volume = 0.5

  var body: some View {
    VStack(spacing: 24) {

      // 1. Variants add .fill, circle, square, slash to the name...
      HStack(spacing: 20) {
        Image(systemName: "heart")
        Image(systemName: "heart.fill")
        Image(systemName: "heart.circle.fill")
        Image(systemName: "heart.circle.fill")
        Image(systemName: "heart.slash")
      }
      .font(.title)

      // 2. or use symbolVariant, which keeps the name clean
      HStack(spacing: 20) {
        Image(systemName: "bell").symbolVariant(.fill)
        Image(systemName: "bell").symbolVariant(.circle)
        Image(systemName: "bell").symbolVariant(.circle.fill)
        Image(systemName: "bell").symbolVariant(.slash)

      }
      .font(.largeTitle)

      // 3. Variable value: the icon changes with a number from 0 to 1
      VStack {
        Image(systemName: "speaker.wave.3", variableValue: volume)
          .font(.system(size: 50))
          .foregroundStyle(.blue)
        Slider(value: $volume)
          .padding(.horizontal)
      }

      // 4. Symbol follow the text weight
      Text("Download \(Image(systemName: "arrow.down.circle.fill"))")
        .font(.title2.bold())
    }
    .padding()
  }
}

#Preview {
    SFSymbolsDemo()
}
