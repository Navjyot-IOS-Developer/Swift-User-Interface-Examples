
import SwiftUI

struct FormattingDemo: View {
  let amount = 1234.567
  let rate = 0.256
  let followers = 1_400_000
  let now = Date.now

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {

      // Numbers
      Text(amount, format: .currency(code: "USD"))                      // money
      Text(amount, format: .number.precision(.fractionLength(1)))       // 1 decimal
      Text(amount, format: .number.precision(.fractionLength(0)))       // no decimals
      Text(rate, format: .percent.precision(.fractionLength(1)))        // percent
      Text(followers, format: .number.notation(.compactName))           // short form

      // Dates and times
      Text(now, format: .dateTime.day().month(.wide).year())            // date
      Text(now, format: .dateTime.hour().minute())                      // time
      Text(now, style: .relative)                                       // "2 minutes"

      // Units
      Text(Measurement(value: 5, unit: UnitLength.kilometers),
           format: .measurement(width: .abbreviated))
    }
    .padding()
  }
}

#Preview { FormattingDemo() }
