import Foundation

struct GetTAResponse: Codable {
    let success: Bool
    let message: String
    let data: [TADetail]
}

struct TADetail: Codable {
    let id: Int
    let name, email: String
    let role: Role
    let availability: Availability
    let createdAt: Date
}

enum Availability: String, Codable {
    case available = "AVAILABLE"
}

enum Role: String, Codable {
    case ta = "TA"
}

final class GetTAService {
    static let shared = GetTAService()
    private init() {}
    
    private let baseURL = "https://your-api-url.com/api"
    
    func fetchTAs() async throws -> [TADetail] {
        print("fetch TA called")
        let endpoint = APIEndpoint(
            path: "\(baseURL)/ta/tas",
            method: .get,
            requiresAuth: true
        )
        do {
            let response = try await APIClient.shared.request(endpoint: endpoint, responseType: GetTAResponse.self)
            print(response.data)
            return response.data
        } catch let error as APIError {
            print(error.localizedDescription)
            throw error
        }
    }
}
