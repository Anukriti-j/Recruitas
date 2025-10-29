import Foundation
import SwiftUI

@MainActor
@Observable
class CandidateViewModel {
//    @Published var state: State
//    
//    init() {
//        self.state = .init()
//    }
//
    var candidates: [CandidateData] = []
    var isLoading: Bool = false
    var showAlert: Bool = false
    var alertMsg: String = ""
    var fullName: String = ""
    var email: String = ""
    var selectedImage: UIImage?
    private let service = CandidateService.shared
    
    func fetchCandidates(
        stages: [String] = ["GD", "L1", "L2", "HR", "OFFER"],
        status: String = "PENDING"
    ) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let fetchedCandidates = try await service.fetchCandidates(stages: stages, status: status)
            self.candidates = fetchedCandidates
        } catch let apiError as APIError {
            alertMsg = apiError.localizedDescription
            showAlert = true
        } catch {
            alertMsg = "Failed to load candidates. Please try again."
            showAlert = true
        }
    }
    
    func createCandidate() async -> Bool {
        email = email.lowercased()
        let request = CandidateRequest(name: fullName, email: email)
        
        do {
            let response = try await service.createCandidate(_request: request)
            if response.success == true, let candidateId = response.data?.id {
                
                if let image = selectedImage {
                    let imageUploadSuccess = try await uploadImage(candidateId: candidateId, image: image)
                    if !imageUploadSuccess {
                        alertMsg = "Candidate created but failed to upload image."
                        showAlert = true
                    }
                }
                
                await fetchCandidates()
                return true
                
            } else {
                alertMsg = response.message ?? "Failed to create candidate."
                showAlert = true
                return false
            }
        } catch {
            alertMsg = "Failed to create candidate. Please try again."
            showAlert = true
            return false
        }
    }
    
    func uploadImage(candidateId: Int, image: UIImage) async -> Bool {
        do {
            let response = try await CandidateService.shared.uploadCandidateImage(candidateId: candidateId, image: image)
            
            if response.success == true {
                await fetchCandidates()
                return true
            } else {
                alertMsg = response.message ?? "Failed to upload image."
                showAlert = true
                return false
            }
        } catch {
            alertMsg = "Failed to upload image. Please try again."
            showAlert = true
            return false
        }
    }
}
//
//extension CandidateViewModel {
//    struct State {
//        var candidates: [CandidateData] = []
//        var isLoading: Bool = false
//        var showAlert: Bool = false
//        var alertMsg: String = ""
//        var fullName: String = ""
//        var email: String = ""
//        var selectedImage: UIImage?
//    }
//}
