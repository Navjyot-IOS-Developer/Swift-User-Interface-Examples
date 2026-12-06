//
//  GradientsOverviewDemo.swift
//  052_GradientsOverviewDemo
//
//  Created by Nav on 06/12/26.
//

import SwiftUI

struct GradientsOverviewDemo: View {
    var body: some View {
      VStack(spacing: 14) {

        //1. The shortcut: every color has subtle. gradient
        RoundedRectangle(cornerRadius: 16)
          .fill(Color.blue.gradient)
          .frame(height: 60)

        // 2. A gradient from a list of colors
        RoundedRectangle(cornerRadius: 16)
          .fill(LinearGradient(colors: [.blue, .purple],
                               startPoint: .leading,
                               endPoint: .trailing))
          .frame(height: 60)

        // 3. Stops choose where each color sits (0 is the start 1 is the end)
        RoundedRectangle(cornerRadius: 16)
          .fill(LinearGradient(stops: [
            Gradient.Stop(color: .green, location: 0.0),
            Gradient.Stop(color: .yellow, location: 0.7),
            Gradient.Stop(color: .red, location: 1.0)
          ],
                               startPoint: .leading,
                               endPoint: .trailing))
        // 4. Two stops at the same place make a hard edge (a stripe no blend)
        RoundedRectangle(cornerRadius: 16)
          .fill(LinearGradient(
            stops: [
              Gradient.Stop(color: .orange, location: 0.5),
              Gradient.Stop(color: .teal, location: 0.5)
            ],
            startPoint: .leading, endPoint: .trailing))
          .frame(height: 60)
      }
      .padding()


    }
}

#Preview {
    GradientsOverviewDemo()
}
