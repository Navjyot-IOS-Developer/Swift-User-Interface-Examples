import SwiftUI

// Small brick 1: the top part of a profile
struct ProfileHeader: View {
  let name: String
  let job: String

  var body: some View {
    VStack(spacing: 8) {
      Text(String(name.prefix(1)).uppercased())      // first 2 letters, in capitals
        .font(.title.bold())
        .foregroundStyle(.white)
        .frame(width: 80, height: 80)
        .background(Color.blue, in: Circle())
      Text(name).font(.title2.bold())
      Text(job).foregroundStyle(.secondary)
    }
  }
}

// Small brick 2: one number with a label
struct StatItem: View {
  let value: String
  let label: String

  var body: some View {
    VStack {
      Text(value).font(.title3.bold())
      Text(label).font(.caption).foregroundStyle(.secondary)
    }
    .frame(maxWidth: .infinity)                        // share the width equally
  }
}

// The big screen: just combines the bricks
struct ProfileScreen: View {
  var body: some View {
    VStack(spacing: 24) {
      ProfileHeader(name: "Navjyot", job: "iOS Developer")

      HStack {
        StatItem(value: "120", label: "Posts")
        StatItem(value: "3.4K", label: "Followers")
        StatItem(value: "180", label: "Following")
      }

      Spacer()                                       // push everything up
    }
    .padding()
  }
}

#Preview { ProfileScreen() }

