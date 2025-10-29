import SwiftUI

struct CandidateListView: View {
    @State private var showAddSheet = false
    @State private var selectedStages: Set<String> = []
    @State private var viewModel = CandidateViewModel()
    
    private let allStages = ["GD", "L1", "L2", "HR", "OFFER"]
    
    var body: some View {
        NavigationStack {
            VStack {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(allStages, id: \.self) { stage in
                            Button(action: {
                                toggleStage(stage)
                                Task { await fetchCandidatesForSelectedStages() }
                            }) {
                                Text(stage)
                                    .font(.caption)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(selectedStages.contains(stage) ? Color.blue.opacity(0.2) : Color.gray.opacity(0.1))
                                    .foregroundColor(selectedStages.contains(stage) ? .blue : .primary)
                                    .clipShape(Capsule())
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 4)
                }
                content
                    .safeAreaInset(edge: .bottom) {
                        Color.clear.frame(height: 0) // Ensures list respects bottom safe area
                    }
            }
            .navigationTitle("Candidates")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showAddSheet.toggle()
                    } label: {
                        Image(systemName: "person.badge.plus")
                            .font(.title2)
                            .foregroundStyle(Color.purple)
                    }
                }
            }
            .task { await fetchCandidatesForSelectedStages() }
            .refreshable { await fetchCandidatesForSelectedStages() }
            .sheet(isPresented: $showAddSheet) { AddCandidateView() }
            .alert("Alert", isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.alertMsg)
            }
        }
    }
    
    private func toggleStage(_ stage: String) {
        if selectedStages.contains(stage) {
            selectedStages.remove(stage)
        } else {
            selectedStages.insert(stage)
        }
    }
    
    private func fetchCandidatesForSelectedStages() async {
        await viewModel.fetchCandidates(
            stages: selectedStages.isEmpty ? allStages : Array(selectedStages),
            status: "PENDING"
        )
    }
}

private extension CandidateListView {
    @ViewBuilder
    var content: some View {
        if viewModel.isLoading {
            ProgressView("Loading Candidates...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else if viewModel.candidates.isEmpty {
            ContentUnavailableView("No Candidates Found",
                                   systemImage: "person.crop.circle.badge.xmark")
        } else {
            List(viewModel.candidates, id: \.id) { candidate in
                CandidateRowView(candidate: candidate)
            }
            .listStyle(.inset)
        }
    }
}

struct CandidateRowView: View {
    let candidate: CandidateData
    
    var body: some View {
        NavigationLink(destination: CandidateDetailView(candidate: candidate)) {
            HStack(spacing: 12) {
                CandidateImageView(imageURL: candidate.image)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(candidate.name)
                        .font(.headline)
                    Text(candidate.email)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Text(candidate.interviewStage)
                    .font(.caption)
                    .foregroundColor(.blue)
                    .padding(6)
                    .background(Color.blue.opacity(0.1))
                    .clipShape(Capsule())
            }
            .padding(.vertical, 6)
        }
    }
}

struct CandidateImageView: View {
    let imageURL: String?
    
    var body: some View {
        AsyncImage(url: URL(string: imageURL ?? "")) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: 48, height: 48)
            case .success(let image):
                image.resizable()
                    .scaledToFill()
                    .frame(width: 48, height: 48)
                    .clipShape(Circle())
            case .failure:
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 48)
                    .foregroundStyle(.gray.opacity(0.5))
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview(body: {
    CandidateListView()
})
