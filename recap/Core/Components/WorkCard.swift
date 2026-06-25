import SwiftUI

struct WorkCard: View {
    
    let obra: Obra
    
    var body: some View {
        
        ZStack(alignment: .bottom) {
            
            WorkImage(obra: obra)
                .scaledToFill()
                .frame(width: 170, height: 125)
                .clipShape(RoundedRectangle(cornerRadius: 24))
            
            LinearGradient(
                colors: [
                    .black.opacity(0.8),
                    .clear
                ],
                startPoint: .bottom,
                endPoint: .top
            )
            .frame(height: 120)
                NavigationLink(destination: WorkView(obra: obra)) {
                    GlassButton(text: "Ir para página")
                }
            .padding()
        }
        .frame(width: 170, height: 125)
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

#Preview {
    
    ZStack {
        LinearGradient.appBackground
            .ignoresSafeArea()
        
        NavigationStack {
            WorkCard(obra: mockObras[0])
        }
    }
}
