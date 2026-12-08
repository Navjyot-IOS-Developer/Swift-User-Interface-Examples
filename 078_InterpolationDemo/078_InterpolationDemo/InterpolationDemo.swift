//
//  InterpolationDemo.swift
//  078_InterpolationDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI
import UIKit
import CoreImage.CIFilterBuiltins

// Make a QR code image from any text (the image is tiny: about 30 x 30 pixels)
func makeQRCode(from text: String) -> UIImage {
  let filter = CIFilter.qrCodeGenerator()
  filter.message = Data(text.utf8)
  let context = CIContext()

  if let output = filter.outputImage,
     let cgImage = context.createCGImage(output, from: output.extent) {
    return UIImage(cgImage: cgImage)
  }
  return UIImage(systemName: "xmark.circle") ?? UIImage()   // a safe fallback
}

struct InterpolationDemo: View {
  private let qr = makeQRCode(from: "https://developer.apple.com/swiftui/")

  var body: some View {
    HStack(spacing: 24) {

      VStack {
        Image(uiImage: qr)
          .resizable()                       // enlarged with the default smoothing
          .scaledToFit()
          .frame(width: 150, height: 150)
        Text("default (soft)").font(.caption)
      }

      VStack {
        Image(uiImage: qr)
          .interpolation(.none)              // keep every pixel sharp
          .resizable()
          .scaledToFit()
          .frame(width: 150, height: 150)
        Text(".none (sharp)").font(.caption)
      }
    }
    .padding()
  }
}

#Preview { InterpolationDemo() }

// Output (canvas):
//   [ QR code with slightly blurry, fuzzy squares ]   [ QR code with perfectly sharp squares ]
//        default (soft)                                     .none (sharp)
//   (Scan the sharp one with the camera: it opens Apple's SwiftUI page.)
