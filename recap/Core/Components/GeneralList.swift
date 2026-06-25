import SwiftUI
import SwiftData

struct GeneralList: View {
    
    @Query private var obras: [Obra]
    
    let searchText: String
    let isSearching: Bool
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var filteredWorks: [Obra] {
        obras.filter {
            searchText.isEmpty ||
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 20) {
            
            NavigationLink(destination: FullLibraryView()) {
                
                HStack(spacing: 4) {
                    
                    Text(isSearching ? "Resultados" : "Lista Geral")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.subTitleCarousel)

                    if !isSearching {
                        Image(systemName: "chevron.right")
                            .font(.subheadline)
                            .foregroundColor(.subTitleCarousel)
                    }
                }
                .padding(.horizontal)
            }
            
            LazyVGrid(columns: columns, spacing: 20) {
                
                ForEach(filteredWorks, id: \.id) { obra in
                    WorkCard(obra: obra)
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    
    NavigationStack {
        
        ZStack {
            
            LinearGradient.appBackground
                .ignoresSafeArea()
            
            ScrollView {
                
                GeneralList(
                    searchText: "",
                    isSearching: false
                )
            }
        }
    }
}
