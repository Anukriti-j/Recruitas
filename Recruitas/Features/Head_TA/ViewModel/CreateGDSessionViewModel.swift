import SwiftUI

@MainActor
@Observable
final class CreateGdSessionViewModel {
    var sessionTime = Date()
    var evaluators: [TAData] = []
    var candidates: [CandidateData] = []
    var selectedEvaluator: TAData?
    var selectedCandidates: Set<CandidateData> = []
    var isLoading = false
    var alertMessage = ""
    var showAlert = false
    
    private let service = GDSessionService.shared
    
    func loadData() async {
        isLoading = true
        do {
            evaluators = try await service.fetchEvaluators()
            candidates = try await service.fetchCandidates()
            isLoading = false
        } catch {
            alertMessage = "Failed to load data: \(error.localizedDescription)"
            showAlert = true
            isLoading = false
        }
    }
    
    func createSession() async {
        guard let evaluator = selectedEvaluator else {
            alertMessage = "Please select a TA."
            showAlert = true
            return
        }
        
        guard !selectedCandidates.isEmpty else {
            alertMessage = "Please select at least one student."
            showAlert = true
            return
        }
        
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        let sessionTimeString = formatter.string(from: sessionTime)
        
        let request = GdSessionRequest(
            sessionTime: sessionTimeString,
            evaluatorId: evaluator.id,
            candidateIds: selectedCandidates.map { $0.id }
        )
        
        isLoading = true
        do {
            let response = try await service.createSession(request: request)
            alertMessage = response.success ? "GD Session created successfully!" : response.message
            showAlert = true
            isLoading = false
        } catch {
            alertMessage = "Failed to create session: \(error.localizedDescription)"
            showAlert = true
            isLoading = false
        }
    }
}
