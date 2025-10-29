import Foundation
import SwiftUI

enum ActivityStatus {
    case idle
    case loading
    case success
    case error
    
    var color: Color {
        switch self {
        case .idle: return .gray
        case .loading: return .blue
        case .success: return .green
        case .error: return .red
        }
    }
    
    var icon: String {
        switch self {
        case .idle: return "circle"
        case .loading: return "arrow.clockwise"
        case .success: return "checkmark.circle.fill"
        case .error: return "xmark.circle.fill"
        }
    }
}
