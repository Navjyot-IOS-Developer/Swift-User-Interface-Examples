import SwiftUI
struct AsyncImageDemo: View {
  // URL(string:) returns an Optional. AsyncImage accepts that directly
  private let url = URL(string: "https://picsum.photos/id/237/400/300")
  private let badURL = URL(string: "https://example.invalid/missing.jpg")

  var body: some View {
    ScrollView {
      VStack(spacing: 24) {
        // 1. The simplest form. scale: 2 means "every 2 pixels = 1 point" (shown at 200 x 150)
        AsyncImage(url: url, scale: 2)
        // 2. Content + placeholder: show a spinner, then the resizable picture
        AsyncImage(url: url) { image in
          image
            .resizable()
            .scaledToFill()
        } placeholder: {
          ProgressView()
        }
        .frame(width: 220, height: 150)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        // 3. Phases: you handle loading, success AND failure yourself
        AsyncImage(url: badURL) { phase in
          switch phase {
          case .empty:                                    // still loading
            ProgressView()
          case .success(let image):                       // done
            image.resizable().scaledToFill()
          case .failure:                                  // something went wrong
            VStack(spacing: 6) {
              Image(systemName: "wifi.exclamationmark").font(.title)
              Text("Could not load").font(.caption)
            }
            .foregroundStyle(.secondary)
          @unknown default:
            EmptyView()
          }
        }
        .frame(width: 220, height: 150)
        .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 16))
        // 4. A smooth fade when the picture arrives
        AsyncImage(url: url, transaction: Transaction(animation: .easeIn(duration: 0.5))) { phase in
          if let image = phase.image {
            image.resizable().scaledToFill().transition(.opacity)
          } else {
            Color.gray.opacity(0.15)
          }
        }
        .frame(width: 220, height: 150)
        .clipShape(RoundedRectangle(cornerRadius: 16))
      }
      .padding()
    }}}
#Preview { AsyncImageDemo() }

// Output (canvas / simulator, needs internet):
//   1: a picture of a dog, 200 x 150 points (after a short moment)
//   2: a spinner for a moment, then the picture in a rounded box
//   3: a spinner for a moment, then a grey box with a Wi-Fi warning icon and "Could not load"
//   4: a grey box that fades into the picture
