import SwiftUI

struct SummaryView: View {
    
    let summary: Summary
    
    @State private var showEditSummary = false
    
    var chapterText: String {
        summary.startChapter == summary.endChapter
        ? "\(summary.startChapter)"
        : "\(summary.startChapter)-\(summary.endChapter)"
    }
    
    var body: some View {
        
        ZStack {
            
            LinearGradient.appBackground
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                VStack(spacing: 0) {
                    
                    ZStack(alignment: .bottomLeading) {
                        
                        ZStack {
                            if let imageData = summary.imageData,
                               let uiImage = UIImage(data: imageData) {
                                
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                
                            } else {
                                
                                Rectangle()
                                    .fill(Color.white.opacity(0.08))
                                    .overlay {
                                        Image(systemName: summary.type.icon)
                                            .font(.system(size: 56))
                                            .foregroundColor(.white.opacity(0.6))
                                    }
                            }
                        }
                        .frame(width: UIScreen.main.bounds.width, height: 360)
                        .clipped()
                        
                        LinearGradient(
                            colors: [
                                .clear,
                                .black.opacity(0.9)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .frame(height: 360)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            
                            HStack(spacing: 18) {
                                
                                Text(summary.title)
                                    .font(.largeTitle.bold())
                                    .foregroundColor(.white)
                                    .lineLimit(2)
                                
                                Rectangle()
                                    .fill(.white.opacity(0.7))
                                    .frame(width: 2, height: 42)
                                
                                Text(chapterText)
                                    .font(.title.bold())
                                    .foregroundColor(.white)
                            }
                            
                            Rectangle()
                                .fill(.white.opacity(0.15))
                                .frame(height: 1)
                            
                            Text(summary.type.displayName)
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.ultraThinMaterial.opacity(0.25))
                    }
                    .frame(height: 360)
                    
                    VStack(alignment: .leading, spacing: 20) {
                        
                        if summary.type == .text {
                            
                            Text(summary.content ?? "")
                                .font(.body)
                                .foregroundColor(.white.opacity(0.92))
                                .lineSpacing(4)
                            
                        } else {
                            
                            AudioPlayerCard(audioData: summary.audioData)
                        }
                    }
                    .padding(20)
                }
            }
            .ignoresSafeArea()
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showEditSummary = true
                } label: {
                    Image(systemName: "pencil")
                        .font(.title3.bold())
                        .foregroundColor(.white)
                }
            }
        }
        .toolbarBackground(.hidden, for: .navigationBar)
        .sheet(isPresented: $showEditSummary) {
            EditSummaryView(summary: summary)
        }
    }
}

#Preview {
    NavigationStack {
        SummaryView(
            summary: Summary(
                startChapter: 7,
                endChapter: 10,
                title: "Resumo 1",
                content: "Nos episódios 7 ao 10 de ERASED, a tensão da história aumenta bastante conforme Satoru percebe que seus esforços para salvar Kayo talvez ainda não sejam suficientes para mudar o futuro.",
                type: .text
            )
        )
    }
}
