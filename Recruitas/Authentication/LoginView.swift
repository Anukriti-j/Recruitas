import SwiftUI

struct LoginView: View {
    @Environment(SessionManager.self) private var session
    @State private var viewModel = LoginViewModel()
    @FocusState private var focusedField: Field?
    
    enum Field {
        case email, password
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                
                VStack(spacing: 12) {
                    Image(.coditasLogo)
                        .resizable()
                        .clipShape(Circle())
                        .frame(width: 50, height: 50)
                        .shadow(color: Color.purple.opacity(0.2), radius: 15, x: 0, y: 8)
                    
                    Text("Welcome Back")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.4, green: 0.5, blue: 0.8),
                                    Color(red: 0.6, green: 0.4, blue: 0.8)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    
                    Text("Sign in to continue")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.gray.opacity(0.7))
                }
                .padding(.bottom, 50)
                
                // Form Container
                VStack(spacing: 20) {
                    InputField(label: "Email",
                               systemImage: "envelope.fill",
                               text: $viewModel.email,
                               focusedField: $focusedField,
                               field: .email)
                    
                    SecureInputField(label: "Password",
                                     systemImage: "lock.fill",
                                     text: $viewModel.password,
                                     focusedField: $focusedField,
                                     field: .password)
                    
                    Button {
                        Task {
                            await viewModel.login(using: session)
                        }
                    } label: {
                        if viewModel.isLoading {
                            ProgressView()
                        } else {
                            CustomButton(buttonName: "Log In")
                        }
                    }
                    .disabled(viewModel.isLoading)
                    .padding(.top, 12)
                    
                    HStack {
                        Text("[Contact team for credentials]")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 8)
                }
                .padding(.horizontal, 32)
                
                Spacer()
            }
        }
        .alert(viewModel.alertMsg, isPresented: $viewModel.showAlert) {
            Button("OK", role: .cancel) { }
        }
    }
}

struct InputField: View {
    let label: String
    let systemImage: String
    @Binding var text: String
    @FocusState.Binding var focusedField: LoginView.Field?
    let field: LoginView.Field
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.6))
            
            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.8))
                    .frame(width: 20)
                
                TextField("Enter your \(label.lowercased())", text: $text)
                    .focused($focusedField, equals: field)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
                    .textContentType(field == .email ? .emailAddress : .none)
                    .keyboardType(field == .email ? .emailAddress : .default)
            }
            .padding()
            .background(Color.white.opacity(0.8))
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        focusedField == field
                        ? Color(red: 0.7, green: 0.75, blue: 1.0)
                        : Color.clear,
                        lineWidth: 2
                    )
            )
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        }
    }
}

struct SecureInputField: View {
    let label: String
    let systemImage: String
    @Binding var text: String
    @FocusState.Binding var focusedField: LoginView.Field?
    let field: LoginView.Field
    @State private var isSecure: Bool = true
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.6))
            
            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.8))
                    .frame(width: 20)
                
                Group {
                    if isSecure {
                        SecureField("Enter your \(label.lowercased())", text: $text)
                            .focused($focusedField, equals: field)
                    } else {
                        TextField("Enter your \(label.lowercased())", text: $text)
                            .focused($focusedField, equals: field)
                    }
                }
                .textContentType(.password)
                
                Button(action: { isSecure.toggle() }) {
                    Image(systemName: isSecure ? "eye.slash.fill" : "eye.fill")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.white.opacity(0.8))
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        focusedField == field
                        ? Color(red: 0.7, green: 0.75, blue: 1.0)
                        : Color.clear,
                        lineWidth: 2
                    )
            )
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        }
    }
}
