import SwiftUI

struct CustomButton: View {
    let buttonName: String
    
    var body: some View {
        HStack {
            Text("Log In")
                .font(.system(size: 18, weight: .semibold))
            Image(systemName: "arrow.right")
        }
        .foregroundColor(.white)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(
            LinearGradient(
                colors: [
                    Color(.darkPurple),
                    Color(.neelBlue)
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .cornerRadius(16)
        .shadow(color: Color(red: 0.7, green: 0.7, blue: 1.0).opacity(0.4), radius: 12, x: 0, y: 6)
    }
}

#Preview {
    CustomButton(buttonName: "Log In")
}
