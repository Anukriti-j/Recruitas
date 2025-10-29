import Foundation

import Foundation

enum ValidationResult {
    case success
    case failure(String)
}

struct Validator {
    
    static func isValidEmail(_ email: String) -> Bool {
        let regex = #"^[A-Z0-9._%+-]+@(coditas\.com|example\.com)$"#
        return NSPredicate(format: "SELF MATCHES[c] %@", regex)
            .evaluate(with: email)
    }
    
    static func validateInputFields(name: String?, email: String, password: String?) -> ValidationResult {
        if let name = name {
            if name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return .failure("Fields cannot be left empty")
            }
        }
        
        if let password = password {
            if password.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return .failure("Fields cannot be left empty")
            }
            if !(password.count >= 6) {
                return .failure("Password must have at least 6 characters")
            }
        }
        guard !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return .failure("Fields cannot be left empty")
        }
        
        guard Validator.isValidEmail(email) else {
            return .failure("Invalid email. Please use coditas.com or example.com domain")
        }
        
        return .success
    }
}
