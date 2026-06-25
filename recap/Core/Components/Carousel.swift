import SwiftUI
import SwiftData

struct Carousel: View {
    
    @Query private var obras: [Obra]
    
    let searchText: String
    
    var topWorks: [Obra] {
        
        let filteredWorks = obras.filter {
            searchText.isEmpty ||
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
        
        return Array(
            filteredWorks
                .sorted { $0.chapters > $1.chapters }
                .prefix(3)
        )
    }
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 5) {

            Text("Principais")
                .foregroundColor(.subTitleCarousel)
                .font(.title3)
                .bold()
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {

                HStack(spacing: 16) {

                    ForEach(topWorks, id: \.id) { obra in

                        VStack(alignment: .leading, spacing: 8) {

                            Text(obra.name)
                                .foregroundColor(.white)
                                .font(.title)
                                .bold()

                            Text(obra.synopsis)
                                .foregroundColor(.textSynopsys)
                                .lineLimit(2)

                            WorkImage(obra: obra)
                                .frame(width: 372, height: 226)
                                .overlay(alignment: .bottom) {
                                    
                                    ZStack(alignment: .bottom) {
                                        
                                        LinearGradient(
                                            colors: [
                                                .black.opacity(0.85),
                                                .clear
                                            ],
                                            startPoint: .bottom,
                                            endPoint: .top
                                        )
                                        .frame(height: 120)
                                        
                                        HStack(alignment: .bottom) {
                                            
                                            VStack(alignment: .leading, spacing: 4) {
                                                
                                                Text("Capítulos: \(obra.chapters)")
                                                    .font(.subheadline)
                                                    .bold()
                                                
                                                Text("Status: \(obra.status.displayName)")
                                                    .font(.subheadline)
                                            }
                                            .foregroundColor(.white)
                                            
                                            Spacer()
                                            
                                            NavigationLink(destination: WorkView(obra: obra)) {
                                                GlassButton(text: "Ir para página")
                                            }
                                        }
                                        .padding()
                                    }
                                }
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                        }
                        .frame(width: 372)
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical)
    }
}
#Preview {
    
    ZStack {
        
        LinearGradient.appBackground
            .ignoresSafeArea()
        
        Carousel(searchText: "")
    }
}
