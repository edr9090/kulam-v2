import SwiftUI

/// The home screen — the game discovery feed. This is what opens first.
struct FeedView: View {
    @EnvironmentObject var store: GameStore
    @State private var showingCreate = false
    @State private var selectedSport: Sport? = nil   // nil = "All"

    private var filteredGames: [Game] {
        guard let sport = selectedSport else { return store.games }
        return store.games.filter { $0.sport == sport }
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            KTheme.bg.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    header
                    locationRow
                    sportFilter
                    Text("GAMES NEAR YOU")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(KTheme.sub)
                        .kerning(0.5)
                        .padding(.top, 4)

                    ForEach(filteredGames) { game in
                        GameCard(game: game)
                    }

                    if filteredGames.isEmpty {
                        Text("No games yet — tap + to host one.")
                            .font(.system(size: 14))
                            .foregroundColor(KTheme.sub)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.top, 40)
                    }

                    Color.clear.frame(height: 90) // breathing room above FAB
                }
                .padding(.horizontal, 16)
            }

            createButton
        }
        .sheet(isPresented: $showingCreate) {
            CreateGameView().environmentObject(store)
        }
    }

    // MARK: - Pieces

    private var header: some View {
        HStack(alignment: .center) {
            Text("Kulam")
                .font(.system(size: 30, weight: .heavy))
                .foregroundColor(KTheme.ink)
            Spacer()
            ZStack(alignment: .bottomTrailing) {
                Avatar(person: Person(initials: "ED", color: KTheme.navy), size: 40)
                VerifiedBadge(size: 14).offset(x: 2, y: 2)
            }
        }
        .padding(.top, 8)
    }

    private var locationRow: some View {
        Label("Austin, TX  ·  within 25 mi", systemImage: "mappin.and.ellipse")
            .font(.system(size: 13))
            .foregroundColor(KTheme.sub)
    }

    private var sportFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chip(title: "All", isOn: selectedSport == nil) { selectedSport = nil }
                ForEach(Sport.allCases) { sport in
                    chip(title: sport.rawValue, isOn: selectedSport == sport) {
                        selectedSport = sport
                    }
                }
            }
        }
    }

    private func chip(title: String, isOn: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Pill(text: title,
                 fill: isOn ? KTheme.navy : .white,
                 textColor: isOn ? .white : KTheme.sub,
                 bordered: !isOn)
        }
        .buttonStyle(.plain)
    }

    private var createButton: some View {
        Button { showingCreate = true } label: {
            Image(systemName: "plus")
                .font(.system(size: 26, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 58, height: 58)
                .background(Circle().fill(KTheme.orange))
                .shadow(color: KTheme.orange.opacity(0.4), radius: 10, y: 4)
        }
        .padding(.trailing, 22)
        .padding(.bottom, 18)
    }
}

#Preview {
    FeedView().environmentObject(GameStore())
}
