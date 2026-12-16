//
//  ListRowsView.swift
//  190_ListRowsView
//
//  Created by Nav on 16/12/26.
//
import SwiftUI

struct ListRowsView: View {
  private let products = ["Headphones", "Backpack", "Notebook"]

  var body: some View {
    List(products, id: \.self) { name in
      HStack(spacing: 12) {                              // a row made of a row
        Image(systemName: "shippingbox.fill")
          .font(.title2)
          .foregroundStyle(.blue)
          .frame(width: 36)

        VStack(alignment: .leading, spacing: 2) {
          Text(name).font(.headline)
          Text("In stock").font(.caption).foregroundStyle(.secondary)
        }

        Spacer()
        Text("$99").bold()
      }
      .listRowInsets(EdgeInsets(top: 14, leading: 16, bottom: 14, trailing: 16))   // taller rows
    }
    .listRowSpacing(6)                                     // extra gap between rows (iOS 17)
  }
}

#Preview { ListRowsView() }

// Output: three roomy rows:
//   📦  Headphones                    $99
//       In stock
//   (the same for Backpack and Notebook, each row with extra space inside and between)
