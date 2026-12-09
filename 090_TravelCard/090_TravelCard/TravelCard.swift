//
//  TravelCard.swift
//  090_TravelCard
//
//  Created by Nav on 09/12/26.

import SwiftUI

struct TravelCard: View {
  @State private var isFavorite = false

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {

      // 1. Hero photo from the internet with loading, success and failure (Topic 15)
      AsyncImage(url: URL(string: "https://picsum.photos/id/1018/800/500")) { phase in
        switch phase {
        case .success(let image):
          image.resizable().scaledToFill()                       // Topic 7
        case .failure:
          ZStack {
            Color.gray.opacity(0.2)
            Image(systemName: "photo").font(.largeTitle).foregroundStyle(.secondary)
          }
        default:
          ZStack { Color.gray.opacity(0.15); ProgressView() }
        }
      }
      .frame(height: 200)
      .frame(maxWidth: .infinity)
      .clipped()
      .overlay(alignment: .topTrailing) {                           // Topic 14
        Button {
          isFavorite.toggle()
        } label: {
          Image(systemName: isFavorite ? "heart.fill" : "heart")
            .foregroundStyle(isFavorite ? Color.red : Color.white)
            .padding(10)
            .background(.ultraThinMaterial, in: Circle())
        }
        .padding(12)
        .accessibilityLabel(isFavorite ? "Remove from favorites" : "Add to favorites")   // Topic 18
      }
      .overlay(alignment: .bottomLeading) {
        Label("4.8", systemImage: "star.fill")                     // Bonus A, Topic 4
          .font(.caption.bold())
          .foregroundStyle(.yellow)
          .padding(.horizontal, 10)
          .padding(.vertical, 5)
          .background(.ultraThinMaterial, in: Capsule())
          .padding(12)
          .accessibilityLabel("Rated 4.8 out of 5")
      }

      // 2. Information
      VStack(alignment: .leading, spacing: 10) {
        Text("Mountain Lake Retreat").font(.title3.bold())

        Label("Manali, India", systemImage: "mappin.and.ellipse")
          .font(.subheadline)
          .foregroundStyle(.secondary)

        HStack(spacing: 10) {
          Image("profile")                                          // your asset (Topic 2)
            .resizable()
            .scaledToFill()
            .frame(width: 36, height: 36)
            .clipShape(Circle())                              // Topic 9
            .overlay(Circle().stroke(Color.white, lineWidth: 2))
            .accessibilityHidden(true)
          Text("Hosted by Nav").font(.footnote)
          Spacer()
          Text("$120").font(.title3.bold())
          Text("/ night").font(.footnote).foregroundStyle(.secondary)
        }
      }
      .padding()
    }
    .background(Color(.secondarySystemGroupedBackground))
    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    .shadow(color: .black.opacity(0.12), radius: 10, y: 5)             // after clipping (Topic 9)
    .padding()
  }
}

#Preview { TravelCard() }

// Output (simulator, needs internet):
//   A rounded card with a shadow:
//     top:    a landscape photo (spinner first). A heart button in a frosted circle top right,
//             a "★ 4.8" frosted pill bottom left.
//     below:  "Mountain Lake Retreat", "📍 Manali, India",
//             (round avatar) Hosted by Nav ........ $120 / night
//   Tap the heart: it turns red. VoiceOver says "Add to favorites, button".

