import SwiftUI

struct CreateGdSessionView: View {
    @State private var viewModel = CreateGdSessionViewModel()
    
    var body: some View {
        NavigationStack {
            Form {
                DatePicker("Session Time", selection: $viewModel.sessionTime, displayedComponents: [.date, .hourAndMinute])
                
                //                Section("Select Evaluator") {
                //                    if viewModel.evaluators.isEmpty {
                //                        ProgressView("Loading TAs...")
                //                    } else {
                //                        Picker("Evaluator", selection: $viewModel.selectedEvaluator) {
                //                            Text("Select TA").tag(nil as TAData?)
                //                            ForEach(viewModel.evaluators) { evaluator in
                //                                Text(evaluator.name).tag(evaluator as TAData?)
                //                            }
                //                        }
                //                        .pickerStyle(.menu)
                //                    }
                //                }
                
                Section("Select Candidates") {
                    if viewModel.candidates.isEmpty {
                        ProgressView("Loading Students...")
                    } else {
                        List(viewModel.candidates, id: \.id, selection: $viewModel.selectedCandidates) { candidate in
                            Text(candidate.name)
                        }
                        .environment(\.editMode, .constant(.active))
                        .frame(height: 300)
                    }
                }
                
                Button("Create GD Session") {
                    Task {
                        await viewModel.createSession()
                    }
                }
            }
            .navigationTitle("Create GD Session")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if viewModel.isLoading {
                        ProgressView()
                    }
                }
            }
            .alert(viewModel.alertMessage, isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {}
            }
            .task {
                await viewModel.loadData()
            }
        }
    }
}

//#Preview {
//    CreateGDSessionView()
//}
