import Foundation

@Observable
final class CreateTAViewModel {
    var name = ""
    var email = ""
    var password = ""
    var alertMsg = ""
    var showAlert = false
    var isLoading = false
    var isSuccess = false
    
    private let service = CreateTAService.shared
    
    func createTA() {
        switch Validator.validateInputFields(name: name, email: email, password: password) {
        case .success:
            Task {
                await createTARequest()
            }
        case .failure(let message):
            alertMsg = message
            showAlert = true
        }
    }
    
    private func createTARequest() async {
        isLoading = true
        defer { isLoading = false }
        email = email.lowercased()
        let request = CreateTARequest(name: name, email: email, password: password)
        
        do {
            let response = try await service.createTA(request: request)
            if response.success {
                isSuccess = true
                alertMsg = response.message
                showAlert = true
                resetFields()
            } else {
                alertMsg = response.message
                showAlert = true
            }
        } catch {
            alertMsg = "Failed to create TA. Please try again."
            showAlert = true
        }
    }
    
    private func resetFields() {
        name = ""
        email = ""
        password = ""
    }
}
