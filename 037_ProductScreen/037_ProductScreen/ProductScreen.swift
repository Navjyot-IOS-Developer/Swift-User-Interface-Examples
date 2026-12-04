import SwiftUI

// STEP 1: an enum lists every style. No typos possible (Tutorial 03, Topic 22)
enum AppTextStyle {
  case screenTitle
  case sectionTitle
  case body
  case caption
  case price
}

// STEP 2: define the font and color of each style in ONE place
extension AppTextStyle {
  var font: Font {
    switch self {
    case .screenTitle:
      return .system(.largeTitle, design: .rounded, weight: .bold)
    case .sectionTitle:
      return .system(.title3, design: .rounded, weight: .semibold)
    case .body:
      return .body
    case .caption:
      return .caption
    case .price:
      return Font.system(.title2, design: .rounded).weight(.bold).monospacedDigit()
    }
  }

  var color: Color {
    switch self {
    case .caption: return .secondary
    case .price:   return .green
    default:       return .primary
    }
  }
}

// STEP 3: a ViewModifier applies the style (Tutorial 04, Topic 14)
struct AppTextModifier: ViewModifier {
  let style: AppTextStyle

  func body(content: Content) -> some View {
    content
      .font(style.font)
      .foregroundStyle(style.color)
  }
}

// STEP 4: a short, friendly way to use it: .appText(.price)
extension View {
  func appText(_ style: AppTextStyle) -> some View {
    modifier(AppTextModifier(style: style))
  }
}

// OPTIONAL: fonts as constants, and a custom font that still scales with Dynamic Type
extension Font {
  static let brandTitle = Font.system(.title, design: .rounded, weight: .heavy)
  static let brandBody = Font.custom("Avenir Next", size: 17, relativeTo: .body)
}

// USING THE SYSTEM: the screen has no sizes, weights or colors written in it
struct ProductScreen: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text("Shop").appText(.screenTitle)
      Text("Featured").appText(.sectionTitle)
      Text("Wireless Headphones").appText(.body)
      Text("Noise cancelling, 30 hours battery").appText(.caption)
      Text("$99.00").appText(.price)

      Text("Brand font example").font(.brandBody)
    }
    .padding()
  }
}

#Preview { ProductScreen() }

