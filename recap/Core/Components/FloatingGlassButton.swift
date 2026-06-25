import SwiftUI

struct FloatingGlassButton: View {
    
    let icon: String
    let action: () -> Void
    
    var body: some View {
        
        Button(action: action) {
            
            Image(systemName: icon)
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

#Preview {
    
    ZStack {
        
        LinearGradient.appBackground
            .ignoresSafeArea()
        
        HStack(spacing: 20) {
            
            FloatingGlassButton(icon: "plus") {
                print("Plus tapped")
            }
            
            FloatingGlassButton(icon: "play.fill") {
                print("Play tapped")
            }
            
            FloatingGlassButton(icon: "pause.fill") {
                print("Pause tapped")
            }
        }
    }
}
