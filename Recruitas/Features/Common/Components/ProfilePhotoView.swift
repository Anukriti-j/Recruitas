import SwiftUI

struct ProfilePhotoView: View {
    @Binding var selectedImage: UIImage?
    @State private var isShowingImagePicker = false
    
    var body: some View {
        VStack {
            ZStack(alignment: .bottomTrailing) {
                if let image = selectedImage {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                        .allowsHitTesting(false)
                } else {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 120, height: 120)
                        .foregroundStyle(.gray.opacity(0.5))
                        .allowsHitTesting(false)
                }
                
                Button(action: {
                    isShowingImagePicker = true
                }) {
                    Image(systemName: "pencil.circle.fill")
                        .resizable()
                        .frame(width: 32, height: 32)
                        .foregroundColor(.purple)
                        .background(Circle().fill(Color.white))
                        .shadow(radius: 2)
                }
            }
        }
        .sheet(isPresented: $isShowingImagePicker) {
            ImagePicker(selectedImage: $selectedImage, sourceType: .photoLibrary)
        }
        .padding()
    }
}


// add async image for laoding
