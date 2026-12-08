//
//  SystemImagesDemo.swift
//  070_SystemImagesDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI

struct SystemImagesDemo: View {
    var body: some View {
      VStack(spacing: 24) {

        // 1. The simplest icon
        Image(systemName: "heart")

        // 2. System images behave like text: .font sets the size
        HStack(spacing: 20) {
          Image(systemName: "star.fill").font(.caption)
          Image(systemName: "star.fill").font(.body)
          Image(systemName: "star.fill").font(.title)
          Image(systemName: "star.fill").font(.system(size: 50))
        }
        .foregroundStyle(.yellow)

        // 3. ImageScale: make the icon a little bigger or smaller
        HStack(spacing: 20) {
          Image(systemName: "bell.fill").imageScale(.small)
          Image(systemName: "bell.fill").imageScale(.medium)
          Image(systemName: "bell.fill").imageScale(.large)
        }

        // 4. Weight thicker or thinner lines
        HStack(spacing: 20) {
          Image(systemName: "person.fill").fontWeight(.ultraLight)
          Image(systemName: "person.fill").fontWeight(.regular)
          Image(systemName: "person.fill").fontWeight(.black)
        }
        .font(.largeTitle)

        // 5. Next to text the icon matches the text size automatically
        Label("Favorites", systemImage: "heart.fill")
          .font(.title3)
          .foregroundStyle(.black)
      }
      .padding()
    }
}

#Preview {
    SystemImagesDemo()
}
