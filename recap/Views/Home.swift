import SwiftUI

struct Home: View {
    
    @State private var searchText = ""
    @State private var showCreateWork = false
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                LinearGradient.appBackground
                    .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    
                    VStack(spacing: 5) {
                        
                        VStack(spacing: 10) {
                            
                            Header()
                            
                            FilterBar()
                            
                            SearchBar(searchText: $searchText) {
                                showCreateWork = true
                            }
                        }
                        
                        if searchText.isEmpty {
                            Carousel(searchText: searchText)
                        }
                        
                        GeneralList(
                            searchText: searchText,
                            isSearching: !searchText.isEmpty
                        )
                    }
                    .padding(.top, 5)
                    .padding(.bottom)
                }
            }
            .sheet(isPresented: $showCreateWork) {
                CreateWorkView()
            }
        }
    }
}

#Preview {
    Home()
}
