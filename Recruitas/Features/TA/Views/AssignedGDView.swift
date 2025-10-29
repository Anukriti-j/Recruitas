import SwiftUI

import SwiftUI

// MARK: - Models
struct Student: Identifiable {
    let id = UUID()
    let name: String
    let email: String
    let rollNumber: String
    let course: String
    let profileImage: String
    var gdScore: GDScore?
}

struct GDScore: Codable {
    var english: Double = 0
    var communication: Double = 0
    var attitude: Double = 0
    var thoughtProcess: Double = 0
    var activeListening: Double = 0
    var feedback: String = ""
    var evaluatedDate: Date?
    
    var totalScore: Double {
        (english + communication + attitude + thoughtProcess + activeListening) / 5
    }
    
    var grade: String {
        switch totalScore {
        case 9...10: return "A+"
        case 8..<9: return "A"
        case 7..<8: return "B+"
        case 6..<7: return "B"
        case 5..<6: return "C"
        default: return "D"
        }
    }
}

enum ScoreCriteria: String, CaseIterable {
    case english = "English Proficiency"
    case communication = "Communication Skills"
    case attitude = "Attitude & Behavior"
    case thoughtProcess = "Thought Process"
    case activeListening = "Active Listening"
    
    var icon: String {
        switch self {
        case .english: return "textformat.abc"
        case .communication: return "bubble.left.and.bubble.right"
        case .attitude: return "face.smiling"
        case .thoughtProcess: return "brain.head.profile"
        case .activeListening: return "ear"
        }
    }
    
    var description: String {
        switch self {
        case .english: return "Grammar, vocabulary, and language fluency"
        case .communication: return "Clarity, expression, and articulation"
        case .attitude: return "Positivity, respect, and team spirit"
        case .thoughtProcess: return "Logical reasoning and critical thinking"
        case .activeListening: return "Attention, understanding, and response"
        }
    }
    
    var color: Color {
        switch self {
        case .english: return .blue
        case .communication: return .green
        case .attitude: return .orange
        case .thoughtProcess: return .purple
        case .activeListening: return .pink
        }
    }
}

// MARK: - Main Students List View
struct ContentView: View {
    @State private var students: [Student] = [
        Student(name: "Rahul Sharma", email: "rahul.sharma@college.edu", rollNumber: "CS2021001", course: "Computer Science", profileImage: "person.circle.fill", gdScore: GDScore(english: 8.5, communication: 7.8, attitude: 9.0, thoughtProcess: 8.2, activeListening: 7.5, feedback: "Good performance", evaluatedDate: Date())),
        Student(name: "Priya Patel", email: "priya.patel@college.edu", rollNumber: "CS2021002", course: "Computer Science", profileImage: "person.circle.fill", gdScore: nil),
        Student(name: "Amit Kumar", email: "amit.kumar@college.edu", rollNumber: "CS2021003", course: "Information Technology", profileImage: "person.circle.fill", gdScore: GDScore(english: 7.5, communication: 8.0, attitude: 8.5, thoughtProcess: 7.8, activeListening: 8.2, evaluatedDate: Date().addingTimeInterval(-86400))),
        Student(name: "Sneha Desai", email: "sneha.desai@college.edu", rollNumber: "CS2021004", course: "Computer Science", profileImage: "person.circle.fill", gdScore: nil),
        Student(name: "Vikram Singh", email: "vikram.singh@college.edu", rollNumber: "CS2021005", course: "Electronics", profileImage: "person.circle.fill", gdScore: GDScore(english: 9.0, communication: 8.8, attitude: 9.2, thoughtProcess: 8.9, activeListening: 9.1, evaluatedDate: Date().addingTimeInterval(-172800))),
        Student(name: "Anjali Reddy", email: "anjali.reddy@college.edu", rollNumber: "CS2021006", course: "Computer Science", profileImage: "person.circle.fill", gdScore: nil),
        Student(name: "Rohit Verma", email: "rohit.verma@college.edu", rollNumber: "CS2021007", course: "Information Technology", profileImage: "person.circle.fill", gdScore: nil),
        Student(name: "Meera Iyer", email: "meera.iyer@college.edu", rollNumber: "CS2021008", course: "Computer Science", profileImage: "person.circle.fill", gdScore: GDScore(english: 8.0, communication: 7.5, attitude: 8.3, thoughtProcess: 7.9, activeListening: 8.1, evaluatedDate: Date().addingTimeInterval(-259200)))
    ]
    
    @State private var searchText = ""
    @State private var selectedStudent: Student?
    @State private var showingDetail = false
    
    var evaluatedCount: Int {
        students.filter { $0.gdScore != nil }.count
    }
    
    var pendingCount: Int {
        students.filter { $0.gdScore == nil }.count
    }
    
    var averageScore: Double {
        let scores = students.compactMap { $0.gdScore?.totalScore }
        return scores.isEmpty ? 0 : scores.reduce(0, +) / Double(scores.count)
    }
    
    var filteredStudents: [Student] {
        if searchText.isEmpty {
            return students
        }
        return students.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.rollNumber.localizedCaseInsensitiveContains(searchText) ||
            $0.email.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Stats Header
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        StatsCard(title: "Total Students", value: "\(students.count)", icon: "person.3.fill", color: .blue)
                        StatsCard(title: "Evaluated", value: "\(evaluatedCount)", icon: "checkmark.circle.fill", color: .green)
                        StatsCard(title: "Pending", value: "\(pendingCount)", icon: "clock.fill", color: .orange)
                        StatsCard(title: "Avg Score", value: String(format: "%.1f", averageScore), icon: "star.fill", color: .purple)
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical, 16)
                .background(Color(.systemGray6))
                
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search by name, roll number, or email", text: $searchText)
                    if !searchText.isEmpty {
                        Button(action: { searchText = "" }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding(12)
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding()
                
                // Students List
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(filteredStudents) { student in
                            StudentListCard(student: student) {
                                selectedStudent = student
                                showingDetail = true
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("GD Evaluation")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showingDetail) {
                if let index = students.firstIndex(where: { $0.id == selectedStudent?.id }) {
                    StudentDetailView(student: $students[index])
                }
            }
        }
    }
}

// MARK: - Stats Card
struct StatsCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.title3)
                Text(value)
                    .font(.title2)
                    .fontWeight(.bold)
            }
            .foregroundColor(color)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(width: 110)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Student List Card
struct StudentListCard: View {
    let student: Student
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // Profile Image
                Image(systemName: student.profileImage)
                    .font(.system(size: 40))
                    .foregroundColor(.blue)
                    .frame(width: 60, height: 60)
                    .background(Color.blue.opacity(0.1))
                    .clipShape(Circle())
                
                // Student Info
                VStack(alignment: .leading, spacing: 4) {
                    Text(student.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(student.rollNumber)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text(student.course)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Status Badge
                VStack(spacing: 8) {
                    if let score = student.gdScore {
                        VStack(spacing: 4) {
                            Text(score.grade)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(gradeColor(score.grade))
                            
                            Text(String(format: "%.1f/10", score.totalScore))
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(gradeColor(score.grade).opacity(0.1))
                        .cornerRadius(10)
                    } else {
                        VStack(spacing: 4) {
                            Image(systemName: "clock.badge.exclamationmark")
                                .font(.title2)
                                .foregroundColor(.orange)
                            Text("Pending")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color.orange.opacity(0.1))
                        .cornerRadius(10)
                    }
                }
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .font(.caption)
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    func gradeColor(_ grade: String) -> Color {
        switch grade {
        case "A+", "A": return .green
        case "B+", "B": return .blue
        case "C": return .orange
        default: return .red
        }
    }
}

// MARK: - Student Detail View
struct StudentDetailView: View {
    @Binding var student: Student
    @Environment(\.dismiss) var dismiss
    @State private var gdScore: GDScore
    @State private var hasChanges = false
    
    init(student: Binding<Student>) {
        self._student = student
        self._gdScore = State(initialValue: student.wrappedValue.gdScore ?? GDScore())
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Student Header
                    VStack(spacing: 16) {
                        Image(systemName: student.profileImage)
                            .font(.system(size: 80))
                            .foregroundColor(.blue)
                            .frame(width: 120, height: 120)
                            .background(Color.blue.opacity(0.1))
                            .clipShape(Circle())
                        
                        VStack(spacing: 4) {
                            Text(student.name)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text(student.rollNumber)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            
                            Text(student.course)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            
                            Text(student.email)
                                .font(.caption)
                                .foregroundColor(.blue)
                        }
                        
                        // Overall Score Display
                        if gdScore.totalScore > 0 {
                            VStack(spacing: 8) {
                                HStack(spacing: 20) {
                                    VStack {
                                        Text(gdScore.grade)
                                            .font(.system(size: 48, weight: .bold))
                                            .foregroundColor(gradeColor(gdScore.grade))
                                        Text("Grade")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    
                                    Divider()
                                        .frame(height: 60)
                                    
                                    VStack {
                                        Text(String(format: "%.1f", gdScore.totalScore))
                                            .font(.system(size: 48, weight: .bold))
                                            .foregroundColor(.primary)
                                        Text("Out of 10")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(16)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
                    
                    // Scoring Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("GD Evaluation Criteria")
                            .font(.title3)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        VStack(spacing: 20) {
                            ScoreSlider(
                                title: "English Proficiency",
                                description: "Grammar, vocabulary, and language fluency",
                                icon: "textformat.abc",
                                color: .blue,
                                score: $gdScore.english,
                                hasChanges: $hasChanges
                            )
                            
                            ScoreSlider(
                                title: "Communication Skills",
                                description: "Clarity, expression, and articulation",
                                icon: "bubble.left.and.bubble.right",
                                color: .green,
                                score: $gdScore.communication,
                                hasChanges: $hasChanges
                            )
                            
                            ScoreSlider(
                                title: "Attitude & Behavior",
                                description: "Positivity, respect, and team spirit",
                                icon: "face.smiling",
                                color: .orange,
                                score: $gdScore.attitude,
                                hasChanges: $hasChanges
                            )
                            
                            ScoreSlider(
                                title: "Thought Process",
                                description: "Logical reasoning and critical thinking",
                                icon: "brain.head.profile",
                                color: .purple,
                                score: $gdScore.thoughtProcess,
                                hasChanges: $hasChanges
                            )
                            
                            ScoreSlider(
                                title: "Active Listening",
                                description: "Attention, understanding, and response",
                                icon: "ear",
                                color: .pink,
                                score: $gdScore.activeListening,
                                hasChanges: $hasChanges
                            )
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(16)
                        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
                        
                        // Feedback Section
                        VStack(alignment: .leading, spacing: 12) {
                            Label("Overall Feedback", systemImage: "text.quote")
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            TextEditor(text: $gdScore.feedback)
                                .frame(minHeight: 120)
                                .padding(8)
                                .background(Color(.systemGray6))
                                .cornerRadius(10)
                                .onChange(of: gdScore.feedback) { _ in
                                    hasChanges = true
                                }
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(16)
                        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
                    }
                    
                    // Save Button
                    Button {
                        saveScore()
                    } label: {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                            Text("Save Evaluation")
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [Color.blue, Color.purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                        .shadow(color: Color.blue.opacity(0.3), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal)
                }
                .padding()
            }
            .navigationTitle("GD Evaluation")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    func saveScore() {
        gdScore.evaluatedDate = Date()
        student.gdScore = gdScore
        hasChanges = false
        dismiss()
    }
    
    func gradeColor(_ grade: String) -> Color {
        switch grade {
        case "A+", "A": return .green
        case "B+", "B": return .blue
        case "C": return .orange
        default: return .red
        }
    }
}

// MARK: - Score Slider
struct ScoreSlider: View {
    let title: String
    let description: String
    let icon: String
    let color: Color
    @Binding var score: Double
    @Binding var hasChanges: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: icon)
                        .foregroundColor(color)
                        .font(.title3)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(title)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text(description)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                // Score Display
                Text(String(format: "%.1f", score))
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(color)
                    .frame(width: 50)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(color.opacity(0.1))
                    .cornerRadius(8)
            }
            
            // Slider
            HStack(spacing: 8) {
                Text("0")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Slider(value: $score, in: 0...10, step: 0.5)
                    .accentColor(color)
                    .onChange(of: score) { _ in
                        hasChanges = true
                    }
                
                Text("10")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            // Score Indicator
            HStack(spacing: 0) {
                ForEach(0..<10) { index in
                    Rectangle()
                        .fill(score >= Double(index + 1) ? color : Color.gray.opacity(0.2))
                        .frame(height: 4)
                }
            }
            .cornerRadius(2)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}
