//
//  SystemColorsDemo.swift
//  044_SystemColorsDemo
//
//  Created by Nav on 04/12/26.
//

import SwiftUI

// A small helper view:  a color box with a name under it
// We reuse this ColorSwatch in the next topics. Put it in own file
struct ColorSwatch: View {
  let name: String
  let color: Color

  var body: some View {
    VStack(spacing: 4) {
      RoundedRectangle(cornerRadius: 10)
        .fill(color)
        .frame(height: 50)
        .overlay(
          RoundedRectangle(cornerRadius: 10)
            .stroke(Color.secondary.opacity(0.3))
        )
      Text(name)
        .font(.caption2)
        .lineLimit(1)
        .minimumScaleFactor(0.7)
    }
  }
}
// A tiny model so foreach can loop over the colors
struct SwatchItem: Identifiable {
  let id = UUID()
  let name: String
  let color: Color
}

struct SystemColorsDemo: View {
  // Colors that Apple names for the look
  private let named = [
    SwatchItem(name: "red", color: .red),
    SwatchItem(name: "orange", color: .orange),
    SwatchItem(name: "yellow", color: .yellow),
    SwatchItem(name: "green", color: .green),
    SwatchItem(name: "mint", color: .mint),
    SwatchItem(name: "teal", color: .teal),
    SwatchItem(name: "cyan", color: .cyan),
    SwatchItem(name: "blue", color: .blue),
    SwatchItem(name: "indigo", color: .indigo),
    SwatchItem(name: "purple", color: .purple),
    SwatchItem(name: "pink", color: .pink),
    SwatchItem(name: "brown", color: .brown),
    SwatchItem(name: "gray", color: .gray),
    SwatchItem(name: "black", color: .white)
  ]

  // Colors that Apple names for the job they change in dark color mode
  private let jobs = [
    SwatchItem(name: "systemBackground", color: Color(.systemBackground)),
    SwatchItem(
      name: "secondaryBackground",
      color: Color(.secondarySystemBackground)),
    SwatchItem(name: "label", color: Color(.systemGray5))

  ]

  var body: some View {
    ScrollView {
      VStack(alignment: .leading,spacing: 16) {
        Text("Named by look").font(.headline)
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 70))], spacing: 12) {
          ForEach(named) { item in
            ColorSwatch(name: item.name, color: item.color)
          }
        }

        Text("Named by job (adapt to dark mode)").font(.headline)
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 70))], spacing: 12) {
          ForEach(jobs) { item in
            ColorSwatch(name: item.name, color: item.color)
          }
        }
      }
      .padding()
    }
  }
}

#Preview {
    SystemColorsDemo()
}
