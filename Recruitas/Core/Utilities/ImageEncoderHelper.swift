import Foundation
import UIKit

import UIKit

import UIKit

struct ImageEncoderHelper {
    static func createMultipartBody(
        for image: UIImage,
        boundary: String,
        fieldName: String = "file",
        fileName: String = "image.jpg"
    ) -> Data? {
        guard let imageData = image.jpegData(compressionQuality: 0.9) else { return nil }
        
        var body = Data()
        
        // Start boundary
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        
        // Content-Disposition
        body.append("Content-Disposition: form-data; name=\"\(fieldName)\"; filename=\"\(fileName)\"\r\n".data(using: .utf8)!)
        
        // Content-Type header
        body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
        
        // File data
        body.append(imageData)
        
        // Newline after file
        body.append("\r\n".data(using: .utf8)!)
        
        // End boundary
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        
        return body
    }
}
