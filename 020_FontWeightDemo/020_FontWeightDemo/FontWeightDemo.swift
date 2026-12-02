//
//  FontWeightDemo.swift
//  020_FontWeightDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI


// struct helper type so foreach can list every weight
struct WeightItem: Identifiable {
  let id = UUID()
  let name: String
  let weight: Font.Weight
}

struct FontWeightDemo: View {
  private let items = [
    WeightItem(name: "ultraLight", weight: .ultraLight),
    WeightItem(name: "thin", weight: .thin),
    WeightItem(name: "light", weight: .light),
    WeightItem(name: "regular", weight: .regular),
    WeightItem(name: "medium", weight: .medium),
    WeightItem(name: "semibold", weight: .semibold),
    WeightItem(name: "bold", weight: .bold),
    WeightItem(name: "heavy", weight: .heavy),
    WeightItem(name: "black", weight: .black)
  ]
  var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      ForEach(items) { item in
        Text(item.name)
          .font(.title3)
          .fontWeight(item.weight) // change only the thickness
      }

      // Two ways to set size and weight together
      Text("Way 1: title with bold")
        .font(.title.weight(.bold)) // weight added to the style
      Text("Way: 2: custom size and weight")
        .font(.system(size: 20, weight: .semibold))
    }
    .padding()
  }
}

#Preview {
    FontWeightDemo()
}
