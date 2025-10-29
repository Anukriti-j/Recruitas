import SwiftUI

struct AllGDResultsView: View {
    
    var body: some View {
        NavigationStack {
            List {
                Text("FIle submitted by anukriti")
                Text("FIle submitted by tushar")
                Text("FIle submitted by jay")
            }
            .navigationTitle("All GD Results")
            .navigationBarTitleDisplayMode(.inline)
        }
        
    }
}

#Preview {
    AllGDResultsView()
}
