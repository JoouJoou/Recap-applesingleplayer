import SwiftUI

struct WorkImage: View {
    
    let obra: Obra
    
    var body: some View {
        
        Group {
                        
            if let imageData = obra.imageData,
               let uiImage = UIImage(data: imageData) {
                
                Image(uiImage: uiImage)
                    .resizable()
                
            }
                        
            else if let imageName = obra.image {
                
                Image(imageName)
                    .resizable()
            }
            
            else {
                
                Rectangle()
                    .fill(Color.white.opacity(0.08))
                    .overlay {
                        
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundColor(.white.opacity(0.5))
                    }
            }
        }
    }
}

#Preview {
    
    ZStack {
        
        LinearGradient.appBackground
            .ignoresSafeArea()
        
        WorkImage(
            obra: Obra(
                name: "Attack on Titan",
                chapters: 94,
                currentChapter: 42,
                synopsis: "A humanidade vive cercada por muralhas para se proteger dos Titãs.",
                type: .anime,
                onGoing: false,
                status: .watching,
                image: "eren"
            )
        )
        .scaledToFill()
        .frame(width: 320, height: 220)
        .clipShape(RoundedRectangle(cornerRadius: 28))
    }
}
