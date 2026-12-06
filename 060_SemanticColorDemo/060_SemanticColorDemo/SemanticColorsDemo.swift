import SwiftUI

// Your OWN semantic names: they describe the job, and the value can change later
extension Color {
  static let pageBackground = Color(.systemGroupedBackground)
  static let cardBackground = Color(.secondarySystemGroupedBackground)
  static let textPrimary    = Color.primary
  static let textSecondary  = Color.secondary
  static let danger         = Color.red
  static let success        = Color.green
}

struct SemanticColorsDemo: View {
  var body: some View {
    VStack(spacing: 16) {

      // A card made only of semantic colors
      VStack(alignment: .leading, spacing: 10) {
        Text("Account balance")
          .font(.subheadline)
          .foregroundStyle(Color.textSecondary)
        Text("$2,480.00")
          .font(.largeTitle.bold())
          .foregroundStyle(Color.textPrimary)

        Divider()                                  // uses the system separator color

        HStack {
          Label("Income", systemImage: "arrow.down.circle.fill")
            .foregroundStyle(Color.success)
          Spacer()
          Label("Bills", systemImage: "arrow.up.circle.fill")
            .foregroundStyle(Color.danger)
        }
        .font(.subheadline)
      }
      .padding()
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(Color.cardBackground, in: RoundedRectangle(cornerRadius: 16))
    }
    .padding()
    .frame(maxHeight: .infinity)
    .background(Color.pageBackground)
  }
}

#Preview("Light") { SemanticColorsDemo().preferredColorScheme(.light) }
#Preview("Dark") { SemanticColorsDemo().preferredColorScheme(.dark) }

