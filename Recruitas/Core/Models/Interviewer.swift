import Foundation

struct InterviewerResponse: Identifiable {
    let id: Int
    let name: String
    let email: String
    let isAssigned: Bool
}

struct CreateInterviewerRequest: Codable {
    let name: String
    let email: String
    let password: String
}
