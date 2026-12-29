# Hate Watch iOS

> SwiftUI app to allow users to experience the joy of watching their most hated teams lose.

## Running
1. Start [`cfb-ats-api`](https://github.com/lukes415/cfb-ats-api) on your Mac (`uvicorn main:app --reload`).
2. Open `HateWatch.xcodeproj` in Xcode and run on the Simulator.

The app reads the API address from the `API_BASE_URL` build setting in `Config/HateWatch.xcconfig`, which defaults to `http://localhost:8000/v1`. That only works in the Simulator. To run on a real iPhone:
1. Copy `Config/Local.xcconfig.example` to `Config/Local.xcconfig` (it's gitignored) and set your Mac's LAN address.
2. Start the API with `uvicorn main:app --host 0.0.0.0` so the phone can reach it.

In `.xcconfig` files `//` starts a comment, so URLs are written as `http:/$()/host`, as the example file does.

## Completed
- [x] Team list selector with team logos
- [x] Game cards showing game details such as home team, away team, and start time
- [x] Click-in to indivdual game details
- [x] Connection to cfb-ats-api to pull and display the next game for selected teams
- [x] Fetch predictions from `cfb-ats-api` and show pick + confidence on game cards
- [x] Drill-in game detail view with prediction, key factor chips, venue, weather, and spread
- [x] Selected teams are remembered across app launches

## Next Steps
- [ ] Iterate on existing screens

## Goals
- [x] Create simple design previews and add them to the README
- [x] Allow users to select the teams they want to hate watch
- [x] Fetch predictions from `cfb-ats-api` to let users know whether the model thinks the team will cover
- [ ] Display list of weekly games for all hated teams with spreads, predictions, and probabilities.
- [x] Allow users to drill in to see some of what the model is considering

## Tech
- Swift 5, SwiftUI
- URLSession (async/await)
- Codable structs for API schemas


## Views
### Selecting teams you want to track:

![list of teams](/resources/team_select.png)

### Game cards:

![game cards](/resources/game_cards.png)

### Game details:

![game details](/resources/game_details.png)