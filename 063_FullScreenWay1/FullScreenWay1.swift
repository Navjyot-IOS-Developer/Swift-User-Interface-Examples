//
//  FullScreenWay1.swift
//  063_FullScreenWay1
//
//  Created by Nav on 07/12/26.
//

import SwiftUI

struct FullScreenWay1: View {
    var body: some View {
      ZStack {
        LinearGradient(
          colors: [.indigo, .purple],
          startPoint: .top,
          endPoint: .bottom
        )
        .ignoresSafeArea()

        VStack(spacing: 12) {
          Image(systemName: "sparkes").font(.system(size: 50))
          Text("Full Screen").font(.largeTitle.bold())
        }
        .foregroundStyle(.white)

      }

    }
}

// way 2: A background ona view that fills the screen

struct FullScreenWay2: View {
  var body: some View {
    VStack {
      Text("Mint page").font(.largeTitle.bold())
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(Color.mint.opacity(0.3))
  }
}
// Way 3. only some edges for example a coloured header that goes under te notch

struct FullScreenWay3: View {
  var body: some View {
    VStack(spacing: 0) {
      Text("Header")
        .font(.title2.bold())
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.blue.ignoresSafeArea(edges: .top))
      Spacer()
    }
  }
}

#Preview("Way 1") { FullScreenWay1() }
#Preview("Way 2") { FullScreenWay2() }
#Preview("Way 3") {FullScreenWay3() }

