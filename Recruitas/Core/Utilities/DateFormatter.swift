import Foundation

struct DateHelper {
    
    static func date(from zonedString: String) -> Date? {
        let cleaned = zonedString.components(separatedBy: "[").first ?? zonedString
        
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        
        return formatter.date(from: cleaned)
    }
}

// extension 
