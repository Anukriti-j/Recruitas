import Foundation
import SwiftUI

struct SelectionMetrics {
    var totalCandidates: Int
    var selectedCandidates: Int
    var rejectedCandidates: Int
    var pendingReview: Int
    var averageScore: Double
    var passRate: Double
}

struct RoundsData: Identifiable {
    let id = UUID()
    let name: String
    let applicants: Int
    let selected: Int
}

struct StageData: Identifiable {
    let id = UUID()
    let stage: String
    let count: Int
    let color: Color
}
