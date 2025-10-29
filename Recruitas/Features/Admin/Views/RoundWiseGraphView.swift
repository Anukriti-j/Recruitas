//import SwiftUI
//import Charts
//
//struct RoundWiseGraphView: View {
//    @State private var RoundWiseData = [
//        RoundsData(name: "GD", applicants: 450, selected: 125),
//        RoundsData(name: "L1", applicants: 280, selected: 78),
//        RoundsData(name: "L2", applicants: 320, selected: 89),
//        RoundsData(name: "HR", applicants: 197, selected: 50)
//    ]
//    
//    var body: some View {
//        ChartCard(title: "Round-wise Performance") {
//            if #available(iOS 16.0, *) {
//                Chart(RoundWiseData) { dept in
//                    BarMark(
//                        x: .value("Round", dept.name),
//                        y: .value("Count", dept.applicants)
//                    )
//                    .foregroundStyle(.purple.opacity(0.6))
//                    
//                    BarMark(
//                        x: .value("Round", dept.name),
//                        y: .value("Selected", dept.selected)
//                    )
//                    .foregroundStyle(.green)
//                }
//                .frame(height: 200)
//            } else {
//                VStack(spacing: 12) {
//                    ForEach(RoundWiseData) { dept in
//                        HStack {
//                            Text(dept.name)
//                                .font(.subheadline)
//                                .frame(width: 100, alignment: .leading)
//                            
//                            VStack(alignment: .leading, spacing: 4) {
//                                Text("Applicants: \(dept.applicants)")
//                                    .font(.caption)
//                                Text("Selected: \(dept.selected)")
//                                    .font(.caption)
//                                    .foregroundColor(.green)
//                            }
//                            
//                            Spacer()
//                            
//                            Text("\(Int(Double(dept.selected) / Double(dept.applicants) * 100))%")
//                                .font(.caption)
//                                .fontWeight(.semibold)
//                        }
//                    }
//                }
//            }
//        }
//        .padding(.horizontal)
//    }
//}
//
//#Preview {
//    RoundWiseGraphView()
//}
