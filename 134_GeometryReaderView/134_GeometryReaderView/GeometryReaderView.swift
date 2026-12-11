//
//  GeometryReaderView.swift
//  134_GeometryReaderView
//
//  Created by Nav on 11/12/26.
//
import SwiftUI

struct GeometryReaderView: View {
  var body: some View {
    VStack(spacing: 24) {

      // 1. A bar that is always 70% of the width, on any screen size
      GeometryReader { proxy in
        ZStack(alignment: .leading) {
          Capsule().fill(Color.gray.opacity(0.2))
          Capsule().fill(Color.blue)
            .frame(width: proxy.size.width * 0.7)   // 70% of the available width
        }
      }
      .frame(height: 16)

      // 2. A 30 / 70 split, and show the width we received
      GeometryReader { proxy in
        HStack(spacing: 0) {
          Color.orange.opacity(0.4).frame(width: proxy.size.width * 0.3)
          Color.teal.opacity(0.4).frame(width: proxy.size.width * 0.7)
        }
        .overlay(Text("Width: \(Int(proxy.size.width))"))
      }
      .frame(height: 60)
    }
    .padding()
  }
}

#Preview { GeometryReaderView() }

// Output (iPhone preview):
//   [==========================--------]   <- a blue bar filling 70% of the width
//   [ orange 30% | teal 70%      ]          <- with the text "Width: 361" (your number may differ)
