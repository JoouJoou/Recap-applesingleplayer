import SwiftUI

struct FilterBar: View {
    
    var body: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {
            
            HStack(spacing: 12) {
                
                ForEach(WorkType.allCases, id: \.self) { type in
                    
                    NavigationLink {
                        CategoryView(type: type)
                    } label: {
                        
                        HStack(spacing: 6) {
                            
                            Text(type.emoji)
                            
                            Text(type.displayName)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color.white)
                        .foregroundColor(.black)
                        .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    NavigationStack {
        FilterBar()
    }
}
