import SwiftUI

struct CandidateDetailView: View {
    var candidate: CandidateData
    
    var body: some View {
        Form {
            Section {
                VStack(spacing: 10) {
                    ProfileView(imageURL: candidate.image)
                        .frame(width: 120, height: 120)
                    
                    Text(candidate.name)
                        .font(.system(size: 32, weight: .medium))
                        .padding(.top, 4)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
            }
            
            Section("Bio") {
                HStack {
                    Text("Email")
                    Spacer()
                    Text(candidate.email)
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text("Interview Stage")
                    Spacer()
                    Text(candidate.interviewStage)
                        .foregroundColor(.secondary)
                }
            }
            
            Section("Status") {
                Text(candidate.status)
                    .foregroundColor(.blue)
            }
            
            Section("Progress") {
                TestView()
                    .frame(maxHeight: 250)
            }
        }
        .navigationTitle("Candidate Detail")
    }
}

struct ProfileView: View {
    var imageURL: String?
    
    var body: some View {
        if let urlString = imageURL, let url = URL(string: urlString) {
            AsyncImage(url: url) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image.resizable()
                        .scaledToFill()
                        .clipShape(Circle())
                case .failure:
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.gray.opacity(0.5))
                @unknown default:
                    EmptyView()
                }
            }
        } else {
            Image(systemName: "person.circle.fill")
                .resizable()
                .scaledToFit()
                .foregroundColor(.gray.opacity(0.5))
        }
    }
}

#Preview {
    CandidateDetailView(candidate: CandidateData(
        id: 1,
        name: "Anukriti",
        email: "anukriti@coditas.com",
        image: "https://res.cloudinary.com/dlpadzxub/image/upload/v17352123/profile.jpg",
        interviewStage: "GD",
        status: "PENDING",
        createdAt: "",
        updatedAt: nil,
    ))
}
