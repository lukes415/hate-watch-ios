# hate-watch-ios

SwiftUI iOS app for tracking upcoming games of your most-hated college football teams. Connects to `cfb-ats-api` for live game data.

## Running

Open `HateWatch.xcodeproj` in Xcode and run on simulator or device. By default the app expects `cfb-ats-api` running locally at `http://localhost:8000` (Simulator only). For a real device, copy `Config/Local.xcconfig.example` to `Config/Local.xcconfig` (gitignored), set your Mac's LAN address, and start the API with `uvicorn main:app --host 0.0.0.0`.

## Architecture

- `Views/TeamListView.swift` — team browser with search; loads teams from bundled `fbs_teams.json`; tracks selected team IDs
- `Views/DashboardView.swift` — shows next upcoming game card for each selected team; calls `/v1/teams/next-game`
- `Views/GameCardView.swift` — reusable card component; shows prediction badge with picked team and confidence
- `Views/GameDetailView.swift` — drill-in view with prediction (pick, confidence bar, key factor chips), venue, weather, and spread
- `Services/APIService.swift` — single `@MainActor` class with `URLSession` async/await calls to the API
- `Models/Game.swift` — `Codable` structs mirroring API response shapes (`NextGame`, `NextGamesResponse`, `VenueDetail`, `WeatherDetail`, `LinesDetail`, `PredictionDetail`)

## Key notes

- Teams list is loaded from a bundled JSON file (`fbs_teams.json` in Resources), not fetched from the API
- `NextGame.formattedDate` (in `Models/Game.swift`) formats the API's UTC ISO 8601 date as Eastern time, e.g. "Sat, Sep 5 · 4:00 PM ET"
- The API base URL comes from the `API_BASE_URL` build setting (`Config/HateWatch.xcconfig`, default `http://localhost:8000/v1`), exposed as `APIBaseURL` in `Config/HateWatch-Info.plist` and read by `APIService.swift`; an optional gitignored `Config/Local.xcconfig` overrides it. No production URL yet. In `.xcconfig` files `//` starts a comment, so write URLs as `http:/$()/host`
- Selected team IDs are a `Set<Int>` in `TeamListVM`, saved to `UserDefaults` (key `selectedTeamIds`) on every toggle and restored on launch; saved IDs no longer in `fbs_teams.json` are dropped

## Next steps (from README)

- Display list of weekly games for all hated teams with spreads, predictions, and probabilities

## Related projects

- `../cfb-ats-api` — backend; run locally before launching the app; `/v1/teams/next-game` returns predictions
- `../cfb-ats-data` — produces the ML model that powers predictions
