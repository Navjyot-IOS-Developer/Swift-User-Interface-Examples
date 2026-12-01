import SwiftUI

// BEFORE: everything in one body (hard to read)
struct ProductBefore: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      Image(systemName: "headphones")
        .font(.system(size: 70))
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.blue.opacity(0.1), in: RoundedRectangle(cornerRadius: 16))
      HStack {
        Text("Wireless Headphones").font(.headline)
        Spacer()
        Text("$99").font(.title3.bold())
      }
      HStack(spacing: 2) {
        ForEach(0..<5) { index in
          Image(systemName: index < 4 ? "star.fill" : "star")
            .foregroundStyle(.yellow)
        }
      }
      Button("Add to Cart") { }
        .buttonStyle(.borderedProminent)
    }
    .padding()
  }
}

// AFTER: each part has a name and its own small view
struct ProductImage: View {                       // separate struct (best for bigger parts)
  let symbol: String

  var body: some View {
    Image(systemName: symbol)
      .font(.system(size: 70))
      .frame(maxWidth: .infinity)
      .padding()
      .background(Color.blue.opacity(0.1), in: RoundedRectangle(cornerRadius: 16))
  }
}

struct StarRating: View {                         // reusable in many screens
  let rating: Int

  var body: some View {
    HStack(spacing: 2) {
      ForEach(0..<5) { index in
        Image(systemName: index < rating ? "star.fill" : "star")
          .foregroundStyle(.yellow)
      }
    }
  }
}

struct ProductAfter: View {
  let name = "Wireless Headphones"
  let price = 99

  // Computed property: fine for a small piece used only in this file
  private var titleRow: some View {
    HStack {
      Text(name).font(.headline)
      Spacer()
      Text("$\(price)").font(.title3.bold())
    }
  }

  var body: some View {                         // now it reads like a short story
    VStack(alignment: .leading, spacing: 12) {
      ProductImage(symbol: "headphones")
      titleRow
      StarRating(rating: 4)
      Button("Add to Cart") { }
        .buttonStyle(.borderedProminent)
    }
    .padding()
  }
}

#Preview { ProductAfter() }

