//
//  SheetNavigationView.swift
//  248. Sheet Navigation
//
//  Created by Nav on 21/12/26.
//
import SwiftUI

struct SheetNavigationView: View {
  @State private var showFlow = false
  @State private var message = "No order yet"

  var body: some View {
    VStack(spacing: 20) {
      Text(message).font(.headline)
      Button("New order") { showFlow = true }
        .buttonStyle(.borderedProminent)
    }
    .sheet(isPresented: $showFlow) {
      OrderFlowSheet(isPresented: $showFlow) {                       // pass the Bool AND a result closure
        message = "Order placed!"
      }
    }
  }
}

struct OrderFlowSheet: View {
  @Binding var isPresented: Bool                                         // lets ANY step close the sheet
  var onFinish: () -> Void
  @State private var item = "Headphones"

  var body: some View {
    NavigationStack {                                                  // the sheet's OWN stack
      Form {
        Picker("Item", selection: $item) {
          ForEach(["Headphones", "Backpack", "Notebook"], id: \.self) { Text($0) }
        }
        NavigationLink("Next: review") {                           // step 2, pushed inside the sheet
          ReviewStep(item: item, isPresented: $isPresented, onFinish: onFinish)
        }
      }
      .navigationTitle("New order")
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button("Cancel") { isPresented = false }
        }
      }
    }
  }
}

struct ReviewStep: View {
  let item: String
  @Binding var isPresented: Bool
  var onFinish: () -> Void

  var body: some View {
    VStack(spacing: 16) {
      Text("Order: \(item)").font(.title2)
      Button("Place order") {
        onFinish()
        isPresented = false                                        // closes the WHOLE sheet
      }
      .buttonStyle(.borderedProminent)
    }
    .navigationTitle("Review")
  }
}

#Preview { SheetNavigationView() }

// Output: tap [New order]: a sheet titled "New order" with an item picker, a "Next: review" row and Cancel.
//   Tap Next: the "Review" screen slides in INSIDE the sheet, with a back button.
//   Tap Place order: the whole sheet closes and the first screen says "Order placed!".
