import Foundation

final class TokenManager {
    static let shared = TokenManager()
    private init() {}
    
    private let accessKey = "accessToken"
    
    var accessToken: String? {
        KeychainManager.shared.read(for: accessKey)
    }
    
    func save(accessToken: String) {
        KeychainManager.shared.save(token: accessToken, for: accessKey)
    }
    
    // MARK: DO WHEN USER LOGS OUT
    func clear() {
        KeychainManager.shared.delete(for: accessKey)
    }
}
