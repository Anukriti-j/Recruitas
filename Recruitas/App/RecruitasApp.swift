import SwiftUI

@main
struct RecruitasApp: App {
    @State private var session = SessionManager()
    
    var body: some Scene {
        WindowGroup {
            Group {
                if session.isLoggedIn {
                    RootView(userRole: session.userRole)
                } else {
                    LoginView()
                }
            }
            .environment(session)
        }
    }
}


// clear models - student [already declared in candidate service]
// add candidate response parsing error
