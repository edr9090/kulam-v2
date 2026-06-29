import SwiftUI

/// One game in the feed. Tap-friendly card with all the trust + logistics info.
struct GameCard: View {
    var game: Game

    private var timeText: String {
        let f = DateFormatter()
        f.dateFormat = "EEE, h:mm a"
        return f.string(from: game.date)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Top row: sport tag + distance
            HStack {
                Pill(text: game.sport.rawValue, fill: .white, textColor: KTheme.ink,
                     bordered: true, leadingDot: game.sport.color)
                Spacer()
                Text(String(format: "%.1f mi away", game.distanceMiles))
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(KTheme.sub)
            }

            // Title
            Text(game.title)
                .font(.system(size: 19, weight: .bold))
                .foregroundColor(KTheme.ink)

            // Time + venue
            HStack(spacing: 14) {
                Label(timeText, systemImage: "clock")
                Label(game.venue, systemImage: "mappin.and.ellipse")
            }
            .font(.system(size: 13))
            .foregroundColor(KTheme.sub)

            // Skill
            Pill(text: game.skill.rawValue, fill: Color(hex: 0xEEF2F7), textColor: KTheme.sub)

            Divider().background(KTheme.line)

            // Host + roster + spots
            HStack(alignment: .center) {
                ZStack(alignment: .bottomTrailing) {
                    Avatar(person: game.host, size: 30)
                    if game.host.verified {
                        VerifiedBadge(size: 13).offset(x: 2, y: 2)
                    }
                }
                VStack(alignment: .leading, spacing: 1) {
                    Text("Host").font(.system(size: 11)).foregroundColor(KTheme.sub)
                    Text(game.host.initials).font(.system(size: 13, weight: .semibold))
                        .foregroundColor(KTheme.ink)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text(game.spotsLeft == 1 ? "1 spot left" : "\(game.spotsLeft) spots left")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(game.isAlmostFull ? KTheme.orange : KTheme.green)
                    HStack(spacing: 8) {
                        RosterStack(people: game.roster)
                        Text("\(game.playerCount)/\(game.capacity)")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(KTheme.sub)
                    }
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: KTheme.cardRadius)
                .fill(KTheme.card)
                .overlay(RoundedRectangle(cornerRadius: KTheme.cardRadius)
                    .stroke(KTheme.line, lineWidth: 1))
        )
    }
}

#Preview {
    GameCard(game: GameStore.sampleGames[0])
        .padding()
        .background(KTheme.bg)
}
