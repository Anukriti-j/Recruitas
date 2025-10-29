import Foundation

struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct UserDataResponse: Codable {
    let id: Int?
    let username: String?
    let role: UserRole?
    let token: String?
    
    let error: String?
    let status: Int?
}

struct LoginResponse: Codable {
    let success: Bool
    let message: String
    let data: UserDataResponse?
}

final class AuthService {
    static let shared = AuthService()
    private init() {}
    
    private let baseURL = "https://gifted-hisako-nearly.ngrok-free.dev/api/auth"
    
    func login(request: LoginRequest) async throws -> LoginResponse {
        let data = try JSONEncoder().encode(request)
        let endpoint = APIEndpoint(
            path: "\(baseURL)/login",
            method: .post,
            body: data
        )
        return try await APIClient.shared.request(endpoint: endpoint, responseType: LoginResponse.self)
    }
}
