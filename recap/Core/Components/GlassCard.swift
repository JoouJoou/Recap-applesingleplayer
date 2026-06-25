import SwiftUI

struct GlassCard<Content: View>: View {

    let content: Content

    init(
        @ViewBuilder content: () -> Content
    ) {

        self.content = content()
    }

    var body: some View {

        VStack {
            content
        }
        .background(
            RoundedRectangle(cornerRadius: 32)
                .fill(Color.white.opacity(0.08))
        )
    }
}

#Preview {
    
    ZStack {
        
        LinearGradient.appBackground
            .ignoresSafeArea()
        
        GlassCard {
            
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Glass Card")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                
                Text("Esse é um preview do componente GlassCard.")
                    .foregroundColor(.white.opacity(0.8))
                
                Button("Botão teste") {
                    
                }
                .foregroundColor(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .glassEffect(
                    .regular.tint(.buttonColor),
                    in: .capsule
                )
            }
            .padding()
        }
        .padding()
    }
}
