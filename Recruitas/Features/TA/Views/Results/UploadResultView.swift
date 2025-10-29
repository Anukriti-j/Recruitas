import SwiftUI

// MARK: File not in use
struct UploadResultView: View {
    @State private var selectedFileURL: URL? = nil
    @State private var showingFilePicker = false
    @State private var uploadStatus: ActivityStatus = .idle
    @State private var uploadMessage = ""

    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                if uploadStatus != .idle {
                    ActivityIndicatorView(status: uploadStatus, message: uploadMessage)
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Selected File")
                        .font(.headline)
                    
                    if let fileURL = selectedFileURL {
                        Text(fileURL.lastPathComponent)
                            .font(.subheadline)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                    } else {
                        Text("No file selected")
                            .foregroundColor(.secondary)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                    }
                }
                
                Spacer()
                
                VStack(spacing: 12) {
                    Button(action: {
                        showingFilePicker = true
                    }) {
                        HStack {
                            Image(systemName: "folder")
                            Text("Choose Excel File")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(uploadStatus == .loading)
                    
                    Button(action: {
                        if let url = selectedFileURL {
                            uploadExcelFile(fileURL: url)
                        }
                    }) {
                        HStack {
                            Image(systemName: "arrow.up.circle.fill")
                            Text("Upload File")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(selectedFileURL != nil && uploadStatus != .loading ? Color.green : Color.gray)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(selectedFileURL == nil || uploadStatus == .loading)
                }
            }
            .padding()
            .navigationTitle("GD Results")
            .toolbarTitleDisplayMode(.inline)
            .toolbar(content: {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink("View All") {
                        AllGDResultsView()
                    }
                }
            })
        }
        .sheet(isPresented: $showingFilePicker) {
            ExcelFilePicker(fileURL: $selectedFileURL)
        }
        .onChange(of: selectedFileURL) { _, newValue in
            if newValue != nil {
                uploadStatus = .idle
                uploadMessage = "File ready to upload"
            }
        }
    }
    
    func uploadExcelFile(fileURL: URL) {
        uploadStatus = .loading
        uploadMessage = "Uploading \(fileURL.lastPathComponent)..."
        
        let uploadURL = URL(string: "https://yourbackend.com/api/uploadExcel")!
        
        var request = URLRequest(url: uploadURL)
        request.httpMethod = "POST"
        
        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        var data = Data()
        let filename = fileURL.lastPathComponent
        let mimetype = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
        
        do {
            let fileData = try Data(contentsOf: fileURL)
            
            data.append("--\(boundary)\r\n".data(using: .utf8)!)
            data.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
            data.append("Content-Type: \(mimetype)\r\n\r\n".data(using: .utf8)!)
            data.append(fileData)
            data.append("\r\n".data(using: .utf8)!)
            data.append("--\(boundary)--\r\n".data(using: .utf8)!)
            
            URLSession.shared.uploadTask(with: request, from: data) { responseData, response, error in
                DispatchQueue.main.async {
                    if let error = error {
                        uploadStatus = .error
                        uploadMessage = "Upload failed: \(error.localizedDescription)"
                        return
                    }
                    
                    guard let httpResponse = response as? HTTPURLResponse else {
                        uploadStatus = .error
                        uploadMessage = "Invalid response from server"
                        return
                    }
                    
                    if httpResponse.statusCode == 200 {
                        uploadStatus = .success
                        uploadMessage = "Upload successful! File: \(filename)"
                        
                        // Auto-reset after 3 seconds
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                            selectedFileURL = nil
                            uploadStatus = .idle
                            uploadMessage = "Select an Excel file to upload"
                        }
                    } else {
                        uploadStatus = .error
                        uploadMessage = "Upload failed with status code \(httpResponse.statusCode)"
                    }
                }
            }.resume()
            
        } catch {
            uploadStatus = .error
            uploadMessage = "Cannot read file data: \(error.localizedDescription)"
        }
    }
}

#Preview {
    UploadResultView()
}
