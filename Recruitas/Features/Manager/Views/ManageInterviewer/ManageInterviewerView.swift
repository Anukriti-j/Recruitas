import SwiftUI

struct ManageInterviewerView: View {
    
    enum FilterType: String, CaseIterable {
        case free = "Free"
        case assigned = "Assigned"
    }
    
    @State private var selectedFilter: FilterType = .free
    
    @State private var interviewerList = [
        InterviewerResponse(id: 1, name: "Anukriti", email: "anukriti@coditas.com", isAssigned: false),
        InterviewerResponse(id: 2, name: "Sudeepta", email: "sudeepta@coditas.com", isAssigned: true),
        InterviewerResponse(id: 3, name: "Chetan", email: "chetan@coditas.com", isAssigned: false),
        InterviewerResponse(id: 4, name: "Vivek", email: "vivek@coditas.com", isAssigned: true)
    ]
    
    @State private var showAddSheet = false
    
    var filteredInterviewers: [InterviewerResponse] {
        switch selectedFilter {
        case .free:
            return interviewerList.filter { !$0.isAssigned }
        case .assigned:
            return interviewerList.filter { $0.isAssigned }
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                Picker("Filter", selection: $selectedFilter) {
                    ForEach(FilterType.allCases, id: \.self) { filter in
                        Text(filter.rawValue)
                            .tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top)
                
                List {
                    ForEach(filteredInterviewers, id: \.id) { interviewer in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(interviewer.name)
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                if interviewer.isAssigned {
                                    Text("Assigned")
                                        .font(.caption)
                                        .padding(4)
                                        .background(Color.pastelPurple.opacity(0.2))
                                        .foregroundColor(.darkPurple)
                                        .cornerRadius(6)
                                } else {
                                    Text("Free")
                                        .font(.caption)
                                        .padding(4)
                                        .background(Color.green.opacity(0.2))
                                        .foregroundColor(.green)
                                        .cornerRadius(6)
                                }
                            }
                            Text(interviewer.email)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .onDelete { indexSet in
                        interviewerList.remove(atOffsets: indexSet)
                    }
                }
                .listStyle(.plain)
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
        }
        .sheet(isPresented: $showAddSheet) {
            CreateInterviewerView()
        }
    }
}

#Preview {
    ManageInterviewerView()
}
