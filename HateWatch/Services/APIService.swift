import Foundation

@MainActor
class APIService {
    static let shared = APIService()
    // Set per build via the API_BASE_URL build setting (Config/HateWatch.xcconfig),
    // which Info.plist exposes as APIBaseURL. Falls back to the local dev server.
    private let baseURL: String = {
        let fallback = "http://localhost:8000/v1"
        guard let value = Bundle.main.object(forInfoDictionaryKey: "APIBaseURL") as? String else {
            return fallback
        }
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty { return fallback }
        return trimmed.hasSuffix("/") ? String(trimmed.dropLast()) : trimmed
    }()
    
    func fetchNextGames(for teamIds: [Int]) async throws -> [NextGame] {
        let idsString = teamIds.map(String.init).joined(separator: ",")
        let urlString = "\(baseURL)/teams/next-game?team_ids=\(idsString)"

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let decoded = try JSONDecoder().decode(NextGamesResponse.self, from: data)
        return decoded.games
    }
}
