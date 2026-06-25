import SwiftUI

struct GlassField: View {

    let placeholder: String

    @Binding var text: String

    var body: some View {

        TextField(
            placeholder,
            text: $text
        )
        .padding()
        .foregroundColor(.white)
    }
}

#Preview {
    
    struct PreviewWrapper: View {
        
        @State private var text = ""
        
        var body: some View {
            
            ZStack {
                
                LinearGradient.appBackground
                    .ignoresSafeArea()
                
                GlassCard {
                    
                    VStack(spacing: 0) {
                        
                        GlassField(
                            placeholder: "Digite algo...",
                            text: $text
                        )
                        
                        Rectangle()
                            .fill(Color.white.opacity(0.08))
                            .frame(height: 1)
                        
                        GlassField(
                            placeholder: "Outro campo...",
                            text: $text
                        )
                    }
                }
                .padding()
            }
        }
    }
    
    return PreviewWrapper()
}
