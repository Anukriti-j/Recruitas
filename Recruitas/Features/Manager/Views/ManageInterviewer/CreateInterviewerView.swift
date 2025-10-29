import SwiftUI

struct CreateInterviewerView: View {
    @Environment(\.dismiss) var dismiss
    @State private var viewModel: CreateInterviewerViewModel = CreateInterviewerViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Create Interviewer")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.primary)
                    .padding(.top, 60)
                    .padding(.bottom, 40)
                
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Name")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.secondary)
                        
                        CustomInputField(entry: "Enter your name", text: $viewModel.name)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.secondary)
                        
                        CustomInputField(entry: "Enter your email", text: $viewModel.email)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Password")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.secondary)
                        
                        CustomInputField(entry: "Password", text: $viewModel.password)
                    }
                    
                    Button {
                        viewModel.createInterviewer()
                    } label: {
                        CustomButton(buttonName: "Submit")
                    }
                    .padding(.top, 10)
                }
                .padding(.horizontal, 24)
                
                Spacer()
            }
            .onChange(of: viewModel.isSuccess, { oldValue, newValue in
                dismiss()
            })
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .alert("Alert", isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {
                    print("Alert dismissed")
                }
            } message: {
                Text("\(viewModel.alertMsg)")
            }
        }
    }
}

#Preview {
    CreateInterviewerView()
}

