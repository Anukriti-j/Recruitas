import Foundation

@Observable
final class GetTAViewModel {
    var evaluators: [TADetail] = []
    var isLoading = false
    var alertMessage = ""
    var showAlert = false
    
    func loadEvaluators() async {
        print("load evalutaor called")
        isLoading = true
        do {
            let data = try await GetTAService.shared.fetchTAs()
            self.evaluators = data
            isLoading = false
        } catch let error as APIError {
            alertMessage = "Failed to fetch TAs: \(error.localizedDescription)"
            showAlert = true
            isLoading = false
        } catch {
            alertMessage = "Failed to load candidates. Please try again."
            showAlert = true
        }
    }
}
