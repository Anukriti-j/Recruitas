import SwiftUI

enum StageStatus {
    case pending, appearing, proceeding, passed, failed
}

struct StageItem: Identifiable {
    let id = UUID()
    let name: String
    let status: StageStatus
}

struct VerticalActivityTracker: View {
    let stages: [StageItem]

    var body: some View {
        VStack(alignment: .leading) {
            ForEach(stages.indices) { index in
                HStack(alignment: .top) {
                    VStack {
                        Circle()
                            .fill(color(for: stages[index].status))
                            .frame(width: 20, height: 20)
                            .overlay(
                                Circle()
                                    .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                            )
                        
                        // Draw line connecting circles except last item
                        if index != stages.count - 1 {
                            Rectangle()
                                .fill(Color.gray.opacity(0.5))
                                .frame(width: 2, height: 40)
                                .padding(.top, -4)
                        }
                    }
                    
                    Text(stages[index].name)
                        .font(.headline)
                        .foregroundColor(color(for: stages[index].status))
                        .padding(.leading, 8)
                    
                    Spacer()
                }
            }
        }
        .padding()
    }
    
    func color(for status: StageStatus) -> Color {
        switch status {
        case .passed:
            return .green
        case .failed:
            return .red
        case .appearing, .proceeding:
            return .blue
        case .pending:
            return .gray
        }
    }
}

struct TestView: View {
    let stages = [
        StageItem(name: "GD", status: .passed),
        StageItem(name: "L1", status: .passed),
        StageItem(name: "L2", status: .appearing),
        StageItem(name: "Final", status: .pending),
    ]
    
    var body: some View {
        VerticalActivityTracker(stages: stages)
    }
}

#Preview {
    TestView()
}
