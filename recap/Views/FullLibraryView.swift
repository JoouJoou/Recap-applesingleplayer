import SwiftUI
import SwiftData

struct FullLibraryView: View {
    
    @Query private var obras: [Obra]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        
        ZStack {
            
            LinearGradient.appBackground
                .ignoresSafeArea()
            
            ScrollView {
                
                LazyVGrid(columns: columns, spacing: 20) {
                    
                    ForEach(obras, id: \.id) { obra in
                        
                        WorkCard(obra: obra)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Lista Geral")
    }
}

#Preview {
    
    NavigationStack {
        FullLibraryView()
    }
}
