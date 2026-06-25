import SwiftUI

struct WorkSummarySearchBar: View {
    
    @Binding var searchText: String
    
    let isOnGoing: Bool
    let onToggle: () -> Void
    let onAddTapped: () -> Void
    
    var body: some View {
        
        HStack(spacing: 12) {
            
            HStack(spacing: 10) {
                
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.white.opacity(0.7))
                
                TextField(
                    "Pesquisar resumos...",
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
            
            Button(action: onToggle) {
                Image(systemName: isOnGoing ? "pause.fill" : "play.fill")
                    .font(.title3.bold())
                    .foregroundColor(.white)
                    .frame(width: 52, height: 52)
                    .glassEffect(
                        .regular.tint(.buttonColor),
                        in: .circle
                    )
            }
            
            if isOnGoing {
                Button(action: onAddTapped) {
                    Image(systemName: "plus")
                        .font(.title3.bold())
                        .foregroundColor(.white)
                        .frame(width: 52, height: 52)
                        .glassEffect(
                            .regular.tint(.buttonColor),
                            in: .circle
                        )
                }
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    
    struct PreviewWrapper: View {
        
        @State var searchText = ""
        @State var isOnGoing = true
        
        var body: some View {
            
            ZStack {
                
                LinearGradient.appBackground
                    .ignoresSafeArea()
                
                VStack {
                    
                    WorkSummarySearchBar(
                        searchText: $searchText,
                        isOnGoing: isOnGoing,
                        onToggle: {
                            isOnGoing.toggle()
                        },
                        onAddTapped: {
                            print("Add tapped")
                        }
                    )
                    
                    Spacer()
                }
            }
        }
    }
    
    return PreviewWrapper()
}
