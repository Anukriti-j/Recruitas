import Security
import Foundation

final class KeychainManager {
    static let shared = KeychainManager()
    private init() {}
    
    func save(token: String, for key: String) {
        if let data = token.data(using: .utf8) {
            // Delete existing
            delete(for: key)
            
            let query: [String: Any] = [
                kSecClass as String: kSecClassGenericPassword,
                kSecAttrAccount as String: key,
                kSecValueData as String: data
            ]
            SecItemAdd(query as CFDictionary, nil)
        }
    }
    
    func read(for key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var item: AnyObject?
        SecItemCopyMatching(query as CFDictionary, &item)
        
        guard let data = item as? Data,
              let token = String(data: data, encoding: .utf8)
        else { return nil }
        
        return token
    }
    
    func delete(for key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]
        SecItemDelete(query as CFDictionary)
    }
}
