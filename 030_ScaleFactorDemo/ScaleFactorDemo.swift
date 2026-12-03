//
//  ScaleFactorDemo.swift
//  030_ScaleFactorDemo
//
//  Created by Nav on 03/12/26.
//

import SwiftUI

struct ScaleFactorDemo: View {
    var body: some View {
      VStack(alignment: .leading, spacing: 20) {

        // 1. without scaling: the text is cut with...
        Text("Avery long title that does not git")
          .font(.title)
          .lineLimit(1)
          .frame(width: 250)
          .border(Color.gray)

        // 2. with scaling: the text shrinks (up to 50%) to fit
        Text("A very long title that does not fit")
          .font(.title)
          .lineLimit(1)
          .minimumScaleFactor(0.5)
          .frame(width: 250)
          .border(Color.gray)

        // 3. Real use: a big balance number in a small card
        Text("$12, 345, 679.90")
          .font(.system(size: 44, weight: .bold, design: .rounded))
          .lineLimit(1)
          .minimumScaleFactor(0.4)
          .frame(width: 200)
          .border(Color.gray)
      }
      .padding()

    }
}

#Preview {
    ScaleFactorDemo()
}
