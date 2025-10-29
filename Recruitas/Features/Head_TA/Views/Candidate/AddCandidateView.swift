import SwiftUI

struct AddCandidateView: View {
    @Environment(\.dismiss) var dismiss
    @State private var viewModel = CandidateViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                ProfilePhotoView(selectedImage: $viewModel.selectedImage)
                
                Form {
                    Section(header: Text("Personal Info")) {
                        TextField("Full Name", text: $viewModel.fullName)
                            .autocapitalization(.words)
                        
                        TextField("Email", text: $viewModel.email)
                            .keyboardType(.emailAddress)
                    }
                }
            }
            .navigationTitle("Add Candidate")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel", role: .destructive) {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task {
                            await viewModel.createCandidate()
                        }
                    } label: {
                        if viewModel.isLoading {
                            ProgressView()
                        } else {
                            Text("Done")
                        }
                    }
                    .disabled(viewModel.isLoading)
                }
            }
            .alert(viewModel.alertMsg, isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {}
            }
        }
    }
}
