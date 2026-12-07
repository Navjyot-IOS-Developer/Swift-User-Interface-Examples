import SwiftUI

// 1. The whole look of the app in ONE place (Topics 3, 10, 18)
enum Theme {
  static let brandGradient = LinearGradient(colors: [Color.indigo, Color.purple],
                                            startPoint: .topLeading, endPoint: .bottomTrailing)
  static let pageBackground = Color(.systemGroupedBackground)    // adapts to dark mode
  static let cardBackground = Color(.secondarySystemGroupedBackground)
  static let positive = Color.green
  static let negative = Color.red
}

struct Transaction: Identifiable {
  let id = UUID()
  let title: String
  let amount: Double
  let icon: String
}

struct WalletScreen: View {
  private let transactions = [
    Transaction(title: "Coffee Shop", amount: -4.50, icon: "cup.and.saucer.fill"),
    Transaction(title: "Salary", amount: 3200, icon: "banknote.fill"),
    Transaction(title: "Music Plan", amount: -9.99, icon: "music.note"),
    Transaction(title: "Refund", amount: 25, icon: "arrow.uturn.backward.circle.fill")
  ]

  var body: some View {
    ScrollView {
      VStack(spacing: 20) {

        // 2. Balance card: gradient + glow + white text (Topics 11, 12, 6)
        ZStack(alignment: .topLeading) {
          Theme.brandGradient
          RadialGradient(colors: [.white.opacity(0.25), .clear],
                         center: .topTrailing, startRadius: 0, endRadius: 220)

          VStack(alignment: .leading, spacing: 6) {
            Text("Total balance")
              .font(.subheadline)
              .foregroundStyle(.white.opacity(0.8))
            Text(2480.50, format: .currency(code: "USD"))
              .font(.system(size: 38, weight: .bold, design: .rounded))
              .foregroundStyle(.white)
          }
          .padding(20)
        }
        .frame(height: 160)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: Color.purple.opacity(0.35), radius: 12, y: 8)

        // 3. Transaction list on a semantic card color (Topic 18)
        VStack(spacing: 0) {
          ForEach(transactions) { item in
            HStack(spacing: 12) {
              Image(systemName: item.icon)
                .foregroundStyle(.white)
                .frame(width: 40, height: 40)
                .background(item.amount < 0 ? Theme.negative.gradient : Theme.positive.gradient,
                            in: Circle())                // Color.gradient (Topic 10)

              Text(item.title)
              Spacer()
              Text(item.amount, format: .currency(code: "USD"))
                .foregroundStyle(item.amount < 0 ? Theme.negative : Theme.positive)
                .monospacedDigit()
            }
            .padding()

            if item.id != transactions.last?.id {
              Divider().padding(.leading, 68)
            }
          }
        }
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16))
      }
      .padding()
    }
    .background(Theme.pageBackground)                                // adapts to light and dark
  }
}

#Preview("Light") { WalletScreen().preferredColorScheme(.light) }
#Preview("Dark") { WalletScreen().preferredColorScheme(.dark) }

// Output (canvas):
//   A purple-indigo card with a soft glow in the top right corner and a shadow:
//     Total balance
//     $2,480.50                      <- big, white, rounded
//   Below it, one white (light mode) or dark grey (dark mode) card with four rows:
//     (coffee, red circle)   Coffee Shop    -$4.50   red
//     (banknote, green)      Salary      +$3,200.00   green
//     (music, red)           Music Plan     -$9.99   red
//     (refund, green)        Refund        +$25.00   green
//   The page and the list card change automatically in dark mode.

