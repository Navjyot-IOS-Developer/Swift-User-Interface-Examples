//
//  BigImagesDemo.swift
//  089_BigImagesDemo
//
//  Created by Nav on 09/12/26.
//

import SwiftUI
import UIKit
import ImageIO

// Make a small version of a big picture WITHOUT loading the whole big picture first
func downsample(data: Data, maxPixelSize: CGFloat) -> UIImage? {
  // 1. Open the data without decoding it
  let sourceOptions = [kCGImageSourceShouldCache: false] as CFDictionary
  guard let source = CGImageSourceCreateWithData(data as CFData, sourceOptions) else { return nil }

  // 2. Ask for a thumbnail with a maximum size
  let thumbnailOptions = [
    kCGImageSourceCreateThumbnailFromImageAlways: true,
    kCGImageSourceShouldCacheImmediately: true,
    kCGImageSourceCreateThumbnailWithTransform: true,        // keep the right rotation
    kCGImageSourceThumbnailMaxPixelSize: maxPixelSize
  ] as CFDictionary

  guard let cgImage = CGImageSourceCreateThumbnailAtIndex(source, 0, thumbnailOptions) else { return nil }
  return UIImage(cgImage: cgImage)
}
struct DownsampledImage: View {
  let urlString: String
  @State private var image: UIImage?

  var body: some View {
    ZStack {
      Color.gray.opacity(0.15)
      if let image {
        Image(uiImage: image).resizable().scaledToFill()
      } else {
        ProgressView()
      }
    }
    .task {
      guard let url = URL(string: urlString),
            let (data, _) = try? await URLSession.shared.data(from: url) else { return }
      // A 150 point box on a 3x screen needs about 450 pixels. We use 600 to be safe.
      image = downsample(data: data, maxPixelSize: 600)
    }
  }
}

struct BigImagesDemo: View {
  var body: some View {
    // A very large picture (4000 pixels wide), shown in a small box
    DownsampledImage(urlString: "https://picsum.photos/id/1015/4000/3000")
      .frame(width: 220, height: 150)
      .clipShape(RoundedRectangle(cornerRadius: 16))
      .padding()
  }
}

#Preview { BigImagesDemo() }

// Output (simulator, needs internet):
//   A spinner, then a small nature picture in a rounded box.
//   In memory it is a 600 pixel picture (about 1.4 MB), not a 4000 pixel one (about 48 MB).
