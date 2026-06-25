import SwiftUI

struct SearchBar: View {
    
    @Binding var searchText: String
    
    let onAddTapped: () -> Void

    
    var body: some View {
        
        HStack(spacing: 12) {
            
            HStack(spacing: 10) {
                
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.white.opacity(0.7))
                
                TextField(
                    "Pesquisar obras...",
                    text: $searchText
                )
                .foregroundColor(.white)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .glassEffect(
                .regular.tint(.white.opacity(0.08)),
                in: .capsule
            )
            
            FloatingGlassButton(icon: "plus") {
                onAddTapped()
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    
    struct PreviewWrapper: View {
        
        @State private var searchText = ""
        
        var body: some View {
            
            ZStack {
                
                LinearGradient.appBackground
                    .ignoresSafeArea()
                
                VStack {
                    
                    SearchBar(
                        searchText: $searchText,
                        onAddTapped: {
                            print("Adicionar")
                        }
                    )
                    
                    Spacer()
                }
                .padding(.top, 40)
            }
        }
    }
    
    return PreviewWrapper()
}
