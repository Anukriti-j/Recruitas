import Foundation
import SwiftUI

@Observable
final class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var isLoading = false
    var alertMsg: String = ""
    var showAlert = false
    
    private let service = AuthService.shared
    
    func login(using session: SessionManager) async {
        switch Validator.validateInputFields(name: nil, email: email, password: password) {
        case .success:
            isLoading = true
            defer { isLoading = false }
            
            let request = LoginRequest(email: email, password: password)
            
            do {
                let response = try await service.login(request: request)
                
                if response.success,
                   let token = response.data?.token {
                    
                    TokenManager.shared.save(accessToken: token)
                    await session.setSession(from: response)
                    
                } else {
                    alertMsg = response.data?.error ?? response.message
                    showAlert = true
                }
                
            } catch let apiError as APIError {
                alertMsg = apiError.localizedDescription
                showAlert = true
            } catch {
                alertMsg = "Something went wrong. Please try again."
                showAlert = true
            }
            
        case .failure(let msg):
            alertMsg = msg
            showAlert = true
        }
    }
}
