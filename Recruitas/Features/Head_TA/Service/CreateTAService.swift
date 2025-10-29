import Foundation
import SwiftUI

struct CreateTARequest: Codable {
    let name: String
    let email: String
    let password: String
}

struct TAResponse: Codable {
    let success: Bool
    let message: String
    let data: TAData?
}

struct TAData: Codable {
    let id: Int
    let name, email: String
    let role, createdAt: String?
}

final class CreateTAService {
    static let shared = CreateTAService()
    private init() {}
    
    private let baseURL = "https://gifted-hisako-nearly.ngrok-free.dev/api"
    
    func createTA(request: CreateTARequest) async throws -> TAResponse {
        let data = try JSONEncoder().encode(request)
        let endpoint = APIEndpoint(
            path: "\(baseURL)/ta/create-ta",
            method: .post,
            body: data,
            requiresAuth: true
        )
        
        let response = try await APIClient.shared.request(endpoint: endpoint, responseType: TAResponse.self)
        return response
    }
}
