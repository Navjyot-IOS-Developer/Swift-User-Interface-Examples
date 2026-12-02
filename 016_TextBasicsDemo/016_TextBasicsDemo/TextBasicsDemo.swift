//
//  TextBasicsDemo.swift
//  016_TextBasicsDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct TextBasicsDemo: View {
  let name = "Happy"
  let score = 95
  let price = 20

    var body: some View {
      VStack(spacing: 12) {
        Text("Text Operations Started")  // 1. the simplest text

        Text("Hi,\(name)") // 2. interpolation pt a value inside text
        Text ("Score: \(score)/100")

        Text(price, format: .currency(code: "USD")) // format a number as money

        Text(Date.now, style: .date) // 4. show todays date

        // 5. verbatim shows the text Exactly no markdown no localization
        Text(verbatim: "**not bold**")
      }
      .padding()
    }
}

#Preview {
    TextBasicsDemo()
}
