import SwiftUI

struct GlassButton: View {
    
    let text: String
    
    var body: some View {
        
        Text(text)
            .font(.subheadline)
            .foregroundColor(.white)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .glassEffect(
                .regular
                    .tint(.buttonColor),
                in: .capsule
            )
    }
}

#Preview {
    GlassButton(text: "Ir para página")
}
