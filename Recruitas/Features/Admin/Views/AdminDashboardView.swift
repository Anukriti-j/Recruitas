import SwiftUI
import Charts

struct AdminDashboardView: View {
    @State private var metrics = SelectionMetrics(
        totalCandidates: 1247,
        selectedCandidates: 342,
        rejectedCandidates: 628,
        pendingReview: 277,
        averageScore: 7.8,
        passRate: 27.4
    )
    
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 30) {
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ],spacing: 16) {
                        
                        MetricsCardView(
                            title: "Total Candidates",
                            value: "\(metrics.totalCandidates)",
                            icon: "person.3.fill",
                            color: .darkPurple
                        )
                        
                        MetricsCardView(
                            title: "Selected",
                            value: "100",
                            icon: "checkmark.circle.fill",
                            color: .green
                        )
                        
                        MetricsCardView(
                            title: "Pending Review",
                            value: "100",
                            icon: "clock.fill",
                            color: .orange,
                        )
                        
                        MetricsCardView(
                            title: "Pass Rate",
                            value: "100",
                            icon: "chart.line.uptrend.xyaxis",
                            color: .purple
                        )
                    }
                    
                   // RoundWiseGraphView()
                }
            }
            .navigationTitle("Analytics Dashboard")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        // Refresh data
                    }) {
                        Image(systemName: "arrow.clockwise")
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                    }
                }
            }
        }
    }
}

#Preview {
    AdminDashboardView()
}
