import SwiftUI

struct RootView: View {
    var userRole: UserRole
    @State private var showUserProfile = false

    var body: some View {
        TabView {
            if userRole == .ta {
                CandidateListView()
                    .tabItem {
                        Label("Students", systemImage: "person")
                    }

                Text("View GD Session")
                    .tabItem {
                        Label("GD", systemImage: "person.3.sequence")
                    }
            }

            if userRole == .taHead {
                CandidateListView()
                    .tabItem {
                        Label("Students", systemImage: "person")
                    }

                CreateGdSessionView()
                    .tabItem {
                        Label("GD", systemImage: "person.3.sequence")
                    }

                ManageTAView()
                    .tabItem {
                        Label("Manage TA", systemImage: "person.3.fill")
                    }
            }

            if userRole == .admin {
                AdminDashboardView()
                    .tabItem {
                        Label("Dashboard", systemImage: "chart.bar.fill")
                    }
            }

            if userRole == .manager {
                CandidateView()
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }

                ManageInterviewerView()
                    .tabItem {
                        Label("Interviewers", systemImage: "person.bubble")
                    }
            }
        }
        .tint(.darkPurple)
        .sheet(isPresented: $showUserProfile) {
            UserProfileView()
        }
    }
}

#Preview {
    RootView(userRole: .ta)
}
