import SwiftUI

struct CustomInputField: View {
    let entry: String
    @Binding var text: String
    
    var body: some View {
        TextField(entry, text: $text)
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
            )
            .textContentType(.name)
            .autocapitalization(.words)
    }
}

#Preview {
    CustomInputField(entry: "Enter name", text: .constant(""))
}

