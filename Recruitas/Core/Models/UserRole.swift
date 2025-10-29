import Foundation

enum UserRole: String, Codable {
    case admin = "ADMIN"
    case manager = "MANAGER"
    case taHead = "HEAD_TA"
    case ta = "TA"
    case interviewer = "INTERVIEWER"
    case unknown
}
