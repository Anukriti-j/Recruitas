import Foundation

protocol Networking {
    func request<T: Decodable>(
        endpoint: APIEndpoint,
        responseType: T.Type
    ) async throws -> T
}

final class APIClient: Networking {
    static let shared = APIClient()
    private init() {}
    
    func request<T: Decodable>(
        endpoint: APIEndpoint,
        responseType: T.Type
    ) async throws -> T {
        let request = try buildRequest(from: endpoint)
        let (data, response) = try await URLSession.shared.data(for: request)
        
        try validateResponse(data: data, response: response)
        
        return try decodeResponse(data: data, to: responseType)
    }
    
    private func buildRequest(from endpoint: APIEndpoint) throws -> URLRequest {
        guard let url = URL(string: endpoint.path) else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.httpBody = endpoint.body
        
        request.allHTTPHeaderFields = endpoint.headers ?? [:]
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        if endpoint.requiresAuth {
            guard let token = TokenManager.shared.accessToken else {
                throw APIError.unauthorized
            }
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        return request
    }
    
    private func validateResponse(data: Data, response: URLResponse) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if httpResponse.statusCode == 401 {
                throw APIError.unauthorized
            }
            let message = String(data: data, encoding: .utf8) ?? "Unknown server error"
            print("Server Error \(httpResponse.statusCode):", message)
            throw APIError.serverError(message: message)
        }
    }
    
    private func decodeResponse<T: Decodable>(data: Data, to type: T.Type) throws -> T {
        do {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .custom { decoder -> Date in
                try Self.decodeZonedDateTime(from: decoder)
            }
            return try decoder.decode(T.self, from: data)
        } catch {
            print("Decoding error:", error)
            throw APIError.decodingError
        }
    }
    
    // MARK: - ZonedDateTime Decoder
    private static func decodeZonedDateTime(from decoder: Decoder) throws -> Date {
        let container = try decoder.singleValueContainer()
        let dateStr = try container.decode(String.self)
        
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let date = isoFormatter.date(from: dateStr) {
            return date
        }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSXXXXX"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        if let date = formatter.date(from: dateStr) {
            return date
        }
        
        print("Failed to parse date:", dateStr)
        return Date()
    }
}
