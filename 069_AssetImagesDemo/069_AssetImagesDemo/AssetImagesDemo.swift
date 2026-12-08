//
//  AssetImagesDemo.swift
//  069_AssetImagesDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI
import UIKit

// A safe image: shows a warning instead of nothing when the name is wrong
struct SafeAssetImage: View {
  let name: String

  var body: some View {
    if UIImage(named: name) != nil {                 // does this asset exist?
      Image(name)
        .resizable()
        .scaledToFit()
    } else {
      VStack(spacing: 6) {
        Image(systemName: "exclamationmark.triangle.fill")
          .foregroundStyle(.orange)
        Text("Image '\(name)' not found")
          .font(.caption)
      }
    }
  }
}

struct AssetImagesDemo: View {
  var body: some View {
    VStack(spacing: 20) {

      // 1. By name (a String). A typo fails silently
      Image("sunset")
        .resizable()
        .scaledToFit()
        .frame(height: 120)
        .clipShape(RoundedRectangle(cornerRadius: 12))

      // 2. Xcode 15 and newer: generated names. A typo is a BUILD error (safer)
      Image(.sunset)
        .resizable()
        .scaledToFit()
        .frame(height: 120)

      // 3. A missing asset: SafeAssetImage tells you what is wrong
      SafeAssetImage(name: "does-not-exist")
        .frame(height: 80)
    }
    .padding()
  }
}

#Preview { AssetImagesDemo() }

// Output (canvas):
//   [ sunset photo with rounded corners ]
//   [ the same photo ]
//   ⚠  Image 'does-not-exist' not found       <- warning, not an empty space
