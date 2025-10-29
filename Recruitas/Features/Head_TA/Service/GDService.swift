import Foundation

struct GdSessionRequest: Codable {
    let sessionTime: String
    let evaluatorId: Int
    let candidateIds: [Int]
}

struct GdSessionResponse: Codable {
    let success: Bool
    let message: String
}

final class GDSessionService {
    static let shared = GDSessionService()
    private init() {}
    
    private let baseURL = "https://your-api-url.com/api"
    
    // Fetch Evaluators (TAs)
    func fetchEvaluators() async throws -> [TAData] {
        return [TAData(id: 1, name: "", email: "", role: nil, createdAt: nil)]
    }
    
    func fetchCandidates(
        stages: [String] = ["GD", "L1", "L2", "HR", "OFFER"],
        status: String = "PENDING"
    ) async -> [CandidateData] {
        do {
            let fetchedCandidates = try await CandidateService.shared.fetchCandidates(stages: stages, status: status)
            return fetchedCandidates
        } catch let apiError as APIError {
            print(apiError)
        } catch {
            print("Failed to load candidates. Please try again.")
        }
        return []
    }
    
    func createSession(request: GdSessionRequest) async throws -> GdSessionResponse {
        guard let url = URL(string: "\(baseURL)/gd-sessions") else {
            throw URLError(.badURL)
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.httpBody = try JSONEncoder().encode(request)
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(GdSessionResponse.self, from: data)
    }
}
