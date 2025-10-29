import SwiftUI

@MainActor
@Observable
final class SessionManager {
    var isLoggedIn: Bool = false
    var userRole: UserRole = .unknown
    var username: String? = nil
    var token: String? = nil
    
    func setSession(from response: LoginResponse) {
        guard response.success,
              let data = response.data,
              let token = data.token else {
            clearSession()
            return
        }
        
        self.token = token
        self.userRole = data.role ?? .unknown
        self.username = data.username
        self.isLoggedIn = true
    }
    
    func clearSession() {
        TokenManager.shared.clear()
        self.token = nil
        self.userRole = .unknown
        self.username = nil
        self.isLoggedIn = false
    }
}
