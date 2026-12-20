//
//  PageIndicatorsDemo.swift
//  232. Page Indicators
//
//  Created by Nav on 20/12/26.
//
import SwiftUI

struct PageIndicatorsDemo: View {
  @State private var page = 0                                          // the current page
  private let titles = ["Welcome", "Track", "Save"]

  var body: some View {
    VStack(spacing: 20) {

      // 1. System dots, with a dark rounded background so they are visible on any color
      TabView {
        ForEach(titles, id: \.self) { title in
          Color.yellow.opacity(0.4).overlay(Text(title).font(.title2))
        }
      }
      .tabViewStyle(.page(indexDisplayMode: .always))
      .indexViewStyle(.page(backgroundDisplayMode: .always))
      .frame(height: 160)

      // 2. Your own dots, driven by the selection
      TabView(selection: $page) {
        ForEach(0..<titles.count, id: \.self) { index in
          Color.blue.opacity(0.25).overlay(Text(titles[index]).font(.title2))
            .tag(index)
        }
      }
      .tabViewStyle(.page(indexDisplayMode: .never))               // hide the system dots
      .frame(height: 160)

      HStack(spacing: 8) {                                         // the custom dots
        ForEach(0..<titles.count, id: \.self) { index in
          Capsule()
            .fill(index == page ? Color.blue : Color.gray.opacity(0.4))
            .frame(width: index == page ? 24 : 8, height: 8)  // the current dot is longer
        }
      }
      .animation(.spring, value: page)

      Button(page < titles.count - 1 ? "Next" : "Get started") {
        if page < titles.count - 1 { withAnimation { page += 1 } }
      }
      .buttonStyle(.borderedProminent)
    }
    .padding()
  }
}

#Preview { PageIndicatorsDemo() }

// Output:
//   Top: a yellow page with system dots on a dark rounded strip.
//   Bottom: a blue page, and under it your own dots: the current one is a long blue pill.
//   Tap Next: the page slides, the long pill moves, and on the last page the button says "Get started".
