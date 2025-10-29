import Foundation

@Observable
class CreateInterviewerViewModel {
    var name = ""
    var email = ""
    var password = ""
    var alertMsg = ""
    var showAlert = false
    var isSuccess = false
    
    func createInterviewer() {
        switch Validator.validateInputFields(name: name, email: email, password: password) {
        case .success:
            CreateInterviewerRequest(name: name, email: email, password: password)
            isSuccess = true
        case .failure(let msg):
            alertMsg = msg
            showAlert = true
        }
        
    }
    
}
