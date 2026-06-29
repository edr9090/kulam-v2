# Kulam — iOS app (SwiftUI)

The real Kulam app. Runs on your Mac with sample data — no backend, no accounts, no setup.

## Open it (60 seconds)

1. Make sure you have **Xcode** installed (free from the Mac App Store).
2. Double-click **`Kulam.xcodeproj`** in this folder.
3. At the top of Xcode, pick a simulator (e.g. **iPhone 16**).
4. Press the **▶ Play** button (or `Cmd + R`).

Kulam opens in the iPhone simulator. Tap around — browse games, tap **+** to host one.

## Edit it live (this is the magic)

- Open any file in the `Kulam/` folder (try **`Theme.swift`**).
- In the top-right of the editor, turn on the **Canvas** (`Cmd + Option + Return`).
- Change a value — e.g. in `Theme.swift` change `orange` to a different color.
- The preview updates **as you type.** No rebuild, no waiting.

That's your real-time loop. Change anything, see it instantly.

## Run on your real iPhone

1. Plug your iPhone into the Mac (or use the same Wi-Fi).
2. In Xcode, pick your iPhone from the device menu at the top.
3. Press **▶**. (First time: Xcode → Settings → Accounts → add your Apple ID, free.)

## Where things live

| File | What it controls |
|------|------------------|
| `Theme.swift` | All colors + the overall look. **Start here.** |
| `FeedView.swift` | The home screen (the game feed). |
| `GameCard.swift` | How each game card looks. |
| `CreateGameView.swift` | The "host a game" form. |
| `RootView.swift` | The bottom tab bar. |
| `GameStore.swift` | The sample games. Edit these to change what shows up. |
| `Models.swift` | Sports, skill levels, the Game shape. |

Sample data is in `GameStore.swift` → `sampleGames`. Later we swap this to pull
real games from the Kulam backend API.
