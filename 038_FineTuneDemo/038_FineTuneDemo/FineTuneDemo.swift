//
//  FineTuneDemo.swift
//  038_FineTuneDemo
//
//  Created by Nav on 04/12/26.
//

import SwiftUI

struct FineTuneDemo: View {
    var body: some View {
      VStack(alignment: .leading, spacing: 16) {

        // 1. Spaced capital label: the classic section header look
        Text("Settings")
          .font(.caption.bold())
          .textCase(.uppercase)
          .tracking(3)
          .foregroundStyle(.secondary)

        // 2. A big title that is a little tighter looks more refined
        Text("Big Tight Tittle")
          .font(.system(size: 40, weight: .bold))
          .tracking(-1)

        // 3. kerning works like tracking but only on Text
        Text("kerning example").kerning(4)

        // 4. Superscript with baselineoffset: x squared
        Text("x\(Text("2").font(.caption).baselineOffset(8)) + y\(Text("2").font(.caption).baselineOffset(8))")
          .font(.title)

        // 5. Lowercase on purpose
        Text("LOUD TEXT").textCase(.lowercase)
      }
      .padding()
    }
}

#Preview {
    FineTuneDemo()
}
