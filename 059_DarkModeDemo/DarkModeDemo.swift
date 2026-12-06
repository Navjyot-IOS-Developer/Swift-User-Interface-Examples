import SwiftUI
import UIKit

// 1. A color that changes by itself, made in CODE (no asset needed)
extension Color {
  static func adaptive(light: Color, dark: Color) -> Color {
    Color(uiColor: UIColor { traits in
      traits.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
    })
  }

  static let cardFill = Color.adaptive(light: Color(white: 1.0), dark: Color(white: 0.17))
  static let accentSoft = Color.adaptive(light: Color.blue.opacity(0.12), dark: Color.blue.opacity(0.30))
}

// 2. Let the USER choose: System, Light or Dark (a very common settings screen)
enum AppTheme: String, CaseIterable, Identifiable {
  case system, light, dark

  var id: Self { self }
  var title: String { rawValue.capitalized }

  // nil means "follow the system"
  var colorScheme: ColorScheme? {
    switch self {
    case .system: return nil
    case .light:  return .light
    case .dark:   return .dark
    }
  }
}

struct DarkModeDemo: View {
  @AppStorage("appTheme") private var theme: AppTheme = .system     // saved on the device

  var body: some View {
    VStack(spacing: 20) {

      Picker("Appearance", selection: $theme) {
        ForEach(AppTheme.allCases) { item in
          Text(item.title).tag(item)
        }
      }
      .pickerStyle(.segmented)

      // These colors adapt, so they look right in both modes
      VStack(alignment: .leading, spacing: 8) {
        Text("Adaptive card").font(.headline)                  // .primary by default
        Text("This card changes with the mode.").foregroundStyle(.secondary)
        Text("Soft tag")
          .font(.caption.bold())
          .foregroundStyle(.blue)
          .padding(.horizontal, 10).padding(.vertical, 4)
          .background(Color.accentSoft, in: Capsule())
      }
      .padding()
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(Color.cardFill, in: RoundedRectangle(cornerRadius: 16))

      // The common MISTAKE: hard-coded colors do not adapt
      Text("Hard-coded white box")
        .foregroundStyle(.black)
        .padding()
        .background(Color.white, in: RoundedRectangle(cornerRadius: 12))
    }
    .padding()
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(theme.colorScheme)                          // apply the choice
  }
}

#Preview("Light") { DarkModeDemo().preferredColorScheme(.light) }
#Preview("Dark") { DarkModeDemo().preferredColorScheme(.dark) }
