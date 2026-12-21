//
//  PassingDataView.swift
//  247. Passing Data Through Sheets
//
//  Created by Nav on 21/12/26.
//
import SwiftUI

struct SheetProduct: Identifiable {                                  // the item must be Identifiable
  let id = UUID()
  let name: String
  let price: Double
}

struct PassingDataView: View {
  private let products = [
    SheetProduct(name: "Headphones", price: 99),
    SheetProduct(name: "Backpack", price: 45)
  ]
  @State private var selectedProduct: SheetProduct?                // a value here opens the sheet
  @State private var showEditName = false
  @State private var userName = "Nav"
  @State private var lastAction = "No action yet"

  var body: some View {
    VStack(spacing: 18) {
      Text(lastAction).font(.footnote).foregroundStyle(.secondary)

      VStack(spacing: 10) {
        ForEach(products) { product in
          Button(product.name) { selectedProduct = product }   // setting the item opens the sheet
        }
      }
      .sheet(item: $selectedProduct) { product in                  // 1. data IN: the product
        ProductSheet(product: product) { added in                 // 2. data OUT: a closure
          lastAction = "Added \(added.name)"
        }
      }

      Divider()
      Text("User: \(userName)")
      Button("Edit name") { showEditName = true }
        .sheet(isPresented: $showEditName) {
          EditNameSheet(name: $userName)                       // 3. TWO-WAY: a Binding
        }
    }
    .padding()
  }
}

struct ProductSheet: View {
  let product: SheetProduct
  var onAdd: (SheetProduct) -> Void                                    // the way back
  @Environment(\.dismiss) private var dismiss

  var body: some View {
    VStack(spacing: 16) {
      Text(product.name).font(.title.bold())
      Text(product.price, format: .currency(code: "USD"))
      Button("Add to cart") {
        onAdd(product)                                           // tell the opener
        dismiss()
      }
      .buttonStyle(.borderedProminent)
    }
    .padding()
    .presentationDetents([.medium])
  }
}

struct EditNameSheet: View {
  @Binding var name: String                                            // edits the opener's value
  @Environment(\.dismiss) private var dismiss

  var body: some View {
    VStack(spacing: 16) {
      TextField("Name", text: $name).textFieldStyle(.roundedBorder)
      Button("Done") { dismiss() }.buttonStyle(.borderedProminent)
    }
    .padding()
    .presentationDetents([.height(200)])
  }
}

#Preview { PassingDataView() }

// Output: tap "Backpack": a sheet shows "Backpack" and "$45.00". Tap Add to cart:
// the sheet closes and "Added Backpack" shows on top.
// Tap "Edit name", change it to "Priya" and tap Done: the screen now says "User: Priya".
