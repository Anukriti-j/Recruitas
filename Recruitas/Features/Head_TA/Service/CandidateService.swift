import Foundation
import SwiftUI

struct CandidateRequest: Codable {
    let name: String
    let email: String
}

struct CandidateResponse: Codable {
    let success: Bool?
    let message: String?
    let data: CandidateData?
}

struct CandidateData: Codable, Hashable {
    let id: Int
    let name, email: String
    let image: String?
    let interviewStage, status: String
    let createdAt: String
    let updatedAt: String?
    
    var createdDate: Date? {
        DateHelper.date(from: createdAt)
    }
    
    var updatedDate: Date? {
        guard let updatedAt else { return nil }
        return DateHelper.date(from: updatedAt)
    }
}

struct CandidateListResponse: Codable {
    let success: Bool
    let message: String
    let data: [CandidateData]
}


final class CandidateService {
    static let shared = CandidateService()
    private init() {}
    
    private let baseURL = "https://gifted-hisako-nearly.ngrok-free.dev/api"
    
    func createCandidate(_request: CandidateRequest) async throws -> CandidateResponse {
        let data = try JSONEncoder().encode(_request)
        let endpoint = APIEndpoint(
            path: "\(baseURL)/candidates/add",
            method: .post,
            body: data,
            requiresAuth: true
        )
        return try await APIClient.shared.request(endpoint: endpoint, responseType: CandidateResponse.self)
    }
    
    func fetchCandidates(stages: [String], status: String) async throws -> [CandidateData] {
        var components = URLComponents(string: "\(baseURL)/ta/candidates")!
        components.queryItems = stages.map { URLQueryItem(name: "stages", value: $0) }
        components.queryItems?.append(URLQueryItem(name: "status", value: status))
        
        guard let url = components.url else { throw APIError.invalidURL }
        
        let endpoint = APIEndpoint(
            path: url.absoluteString,
            method: .get,
            requiresAuth: true
        )
        
        let response = try await APIClient.shared.request(endpoint: endpoint, responseType: CandidateListResponse.self)
        return response.data
    }
    
    func uploadCandidateImage(candidateId: Int, image: UIImage) async throws -> CandidateResponse {
        let boundary = "Boundary-\(UUID().uuidString)"
        
        guard let body = ImageEncoderHelper.createMultipartBody(for: image, boundary: boundary) else {
            throw URLError(.cannotCreateFile)
        }
        
        let headers: [String: String] = [
            "Content-Type": "multipart/form-data; boundary=\(boundary)"
        ]
        
        let endpoint = APIEndpoint(
            path: "\(baseURL)/candidates/\(candidateId)/upload-image",
            method: .post,
            headers: headers,
            body: body,
            requiresAuth: true
        )
        
        return try await APIClient.shared.request(endpoint: endpoint, responseType: CandidateResponse.self)
    }
    
    
}
