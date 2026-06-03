import SwiftUI

/// Bottom tab bar shell. Games is built out; the others are placeholders
/// you can flesh out next.
struct RootView: View {
    var body: some View {
        TabView {
            FeedView()
                .tabItem { Label("Games", systemImage: "basketball.fill") }

            PlaceholderView(title: "Map", icon: "map.fill")
                .tabItem { Label("Map", systemImage: "map.fill") }

            PlaceholderView(title: "Alerts", icon: "bell.fill")
                .tabItem { Label("Alerts", systemImage: "bell.fill") }

            PlaceholderView(title: "Profile", icon: "person.fill")
                .tabItem { Label("Profile", systemImage: "person.fill") }
        }
        .tint(KTheme.orange)
    }
}

struct PlaceholderView: View {
    var title: String
    var icon: String
    var body: some View {
        ZStack {
            KTheme.bg.ignoresSafeArea()
            VStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 44))
                    .foregroundColor(KTheme.sub.opacity(0.5))
                Text("\(title) — coming soon")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(KTheme.sub)
            }
        }
    }
}

#Preview {
    RootView().environmentObject(GameStore())
}
