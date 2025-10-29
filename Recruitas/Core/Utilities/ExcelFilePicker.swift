import Foundation
import SwiftUI
import UniformTypeIdentifiers

struct ExcelFilePicker: UIViewControllerRepresentable {
    @Binding var fileURL: URL?
    @Environment(\.presentationMode) var presentationMode
    
    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let excelTypes = [
            UTType(filenameExtension: "xlsx"),
            UTType(filenameExtension: "xls")
        ].compactMap { $0 }
        
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: excelTypes, asCopy:  true)
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = false
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
    class Coordinator: NSObject, UIDocumentPickerDelegate {
        let parent: ExcelFilePicker
        
        init(parent: ExcelFilePicker) {
            self.parent = parent
        }
        
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard let selectedURL = urls.first else { return }
            parent.fileURL = selectedURL
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}
