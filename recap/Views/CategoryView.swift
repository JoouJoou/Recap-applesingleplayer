import SwiftUI
import SwiftData

struct CategoryView: View {
    
    @Query private var obras: [Obra]
    
    let type: WorkType
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var filteredWorks: [Obra] {
        obras.filter { $0.type == type }
    }
    
    var body: some View {
        
        ZStack {
            
            LinearGradient.appBackground
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                LazyVGrid(columns: columns, spacing: 20) {
                    
                    ForEach(filteredWorks, id: \.id) { obra in
                        
                        WorkCard(obra: obra)
                    }
                }
                .padding()
            }
        }
        .navigationTitle(type.displayName)
    }
}
#Preview {
    
    NavigationStack {
        CategoryView(type: .manga)
    }
}
