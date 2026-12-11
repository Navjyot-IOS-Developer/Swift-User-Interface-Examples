//
//  DistributionView.swift
//  117_DistributionView
//
//  Created by Nav on 11/12/26.
//
import SwiftUI

struct DistributionView: View {
  var body: some View {
    VStack(spacing: 24) {

      // 1. Spacer pushes the items to the two ends
      HStack {
        Text("Headphones")
        Spacer()                                // takes all the free space
        Text("$99").bold()
      }

      // 2. Three equal parts: every child takes the same share of the width
      HStack(spacing: 8) {
        Color.blue.frame(maxWidth: .infinity).frame(height: 40)
        Color.green.frame(maxWidth: .infinity).frame(height: 40)
        Color.orange.frame(maxWidth: .infinity).frame(height: 40)
      }

      // 3. Spacers around an item: centered. Spacer on one side: pushed to the other side
      HStack {
        Spacer()
        Text("Pushed to the right")
      }
      HStack {
        Spacer()
        Text("Centered")
        Spacer()
      }

      // 4. Spacer in a VStack: pushes content to the top and the bottom
      VStack {
        Text("Top")
        Spacer()
        Text("Bottom")
      }
      .frame(height: 100)
    }
    .padding()
  }
}

#Preview { DistributionView() }

// Output (top to bottom):
//   Headphones .......................... $99       <- name on the left, price on the right
//   [ blue ][ green ][ orange ]                     <- three equal boxes across the width
//                    Pushed to the right
//                         Centered
//   Top
//   ...
//   Bottom                                          <- 100 points tall, Top and Bottom at the ends
