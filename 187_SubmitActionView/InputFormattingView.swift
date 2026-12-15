//
//  InputFormattingView.swift
//  187_SubmitActionView
//
//  Created by Nav on 15/12/26.
//

import SwiftUI

struct InputFormattingView: View {
  @State private var price = 19.99                      // a Double, not a String
  @State private var quantity = 3                       // an Int
  @State private var discount = 0.15                    // 0.15 shows as 15%
  @State private var phone = ""

  var body: some View {
    Form {
      TextField("Price", value: $price, format: .currency(code: "USD"))
        .keyboardType(.decimalPad)

      TextField("Quantity", value: $quantity, format: .number)
        .keyboardType(.numberPad)

      TextField("Discount", value: $discount, format: .percent)
        .keyboardType(.decimalPad)

      TextField("Phone (digits only)", text: $phone)
        .keyboardType(.phonePad)
        .onChange(of: phone) { _, newValue in
          phone = newValue.filter { $0.isNumber }   // remove everything that is not a digit
        }

      Text(price * Double(quantity) * (1 - discount), format: .currency(code: "USD"))
        .font(.headline)
    }
  }
}

#Preview { InputFormattingView() }

// Output:
//   Price       $19.99          <- you type numbers, the field keeps the money format
//   Quantity    3
//   Discount    15%
//   Phone       type "+91 (98) 765": it becomes 9198765   <- symbols and spaces are removed
//   $51.57                       <- 19.99 x 3 x 0.85, and it updates when you change a value
