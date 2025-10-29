import SwiftUI

struct ManageTAView: View {
    @State private var viewModel: GetTAViewModel = GetTAViewModel()
    @State private var showAddSheet: Bool = false
    
    
    var body: some View {
        NavigationStack {
            Text("List of TAs")
            List {
                ForEach(viewModel.evaluators, id: \.id) { TA in
                    VStack(alignment: .leading) {
                        Text(TA.name)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        
                        Text(TA.email)
                            .foregroundColor(.secondary)
                    }
                }
                .onDelete { index in
                    // MARK: perform deletion
                }
            }
            .refreshable {
                Task {
                    await viewModel.loadEvaluators()
                }
            }
            .overlay(alignment: .bottomTrailing) {
                Button(action: { showAddSheet.toggle() }) {
                    Image(systemName: "plus")
                        .font(.system(size: 20, weight: .bold))
                        .padding()
                        .background(Color.darkPurple)
                        .foregroundColor(.white)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
                .padding()
            }
            
        }
        .onAppear {
            Task {
                await viewModel.loadEvaluators()
            }
        }
        .sheet(isPresented: $showAddSheet) {
            CreateTAView()
        }
    }
}

#Preview {
    ManageTAView()
}
