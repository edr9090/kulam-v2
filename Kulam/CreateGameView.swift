import SwiftUI

/// Host a new game. Adds to the feed instantly (in-memory for now).
struct CreateGameView: View {
    @EnvironmentObject var store: GameStore
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var venue = ""
    @State private var sport: Sport = .basketball
    @State private var skill: SkillLevel = .all
    @State private var date = Date().addingTimeInterval(60*60)

    var body: some View {
        NavigationStack {
            Form {
                Section("What & where") {
                    TextField("Title (e.g. Saturday Run)", text: $title)
                    TextField("Venue (e.g. Zilker Courts)", text: $venue)
                }
                Section("Details") {
                    Picker("Sport", selection: $sport) {
                        ForEach(Sport.allCases) { Text($0.rawValue).tag($0) }
                    }
                    Picker("Skill level", selection: $skill) {
                        ForEach(SkillLevel.allCases) { Text($0.rawValue).tag($0) }
                    }
                    DatePicker("When", selection: $date)
                }
            }
            .navigationTitle("Host a game")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Post") {
                        store.addGame(title: title, sport: sport, skill: skill,
                                      venue: venue, date: date)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
        .tint(KTheme.orange)
    }
}

#Preview {
    CreateGameView().environmentObject(GameStore())
}
