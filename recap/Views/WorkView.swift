import SwiftUI

struct WorkView: View {
    
    @Environment(\.dismiss) private var dismiss
    let obra: Obra
    
    @State private var showEditWork = false
    @State private var searchText = ""
    @State private var showAddSummary = false
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var filteredSummaries: [Summary] {
        if searchText.isEmpty {
            return obra.summaries
        } else {
            return obra.summaries.filter {
                $0.title.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        
        ZStack {
            
            LinearGradient.appBackground
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                VStack(spacing: 0) {
                    
                    ZStack(alignment: .bottomLeading) {
                        
                        WorkImage(obra: obra)
                            .scaledToFill()
                            .frame(maxWidth: .infinity)
                            .containerRelativeFrame(.horizontal)
                            .frame(height: 320)
                            .clipped()
                        
                        LinearGradient(
                            colors: [
                                .clear,
                                .black.opacity(0.85)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .frame(height: 320)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            
                            Text(obra.name)
                                .font(.largeTitle.bold())
                                .foregroundColor(.white)
                                .lineLimit(2)
                            
                            HStack(spacing: 8) {
                                
                                Text("\(obra.chapters) capítulos")
                                
                                Circle()
                                    .frame(width: 4, height: 4)
                                
                                Text(obra.onGoing ? "Em andamento" : "Finalizado")
                                
                                Circle()
                                    .frame(width: 4, height: 4)
                                
                                Text(obra.status.displayName)
                            }
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.8))
                            
                            Rectangle()
                                .fill(.white.opacity(0.15))
                                .frame(height: 1)
                            
                            Text(obra.synopsis)
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.92))
                                .lineLimit(4)
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.ultraThinMaterial.opacity(0.25))
                    }
                    .frame(height: 320)
                    
                    WorkSummarySearchBar(
                        searchText: $searchText,
                        isOnGoing: obra.status != .paused,
                        onToggle: {
                            obra.status = obra.status == .paused ? .watching : .paused
                        },
                        onAddTapped: {
                            showAddSummary = true
                        }
                    )
                    .padding(.top, 16)
                    
                    VStack(alignment: .leading, spacing: 20) {
                        
                        Text("Resumos")
                            .font(.title2.bold())
                            .foregroundColor(.white)
                        
                        LazyVGrid(columns: columns, spacing: 20) {
                            
                            ForEach(filteredSummaries, id: \.id) { summary in
                                
                                NavigationLink {
                                    SummaryView(summary: summary)
                                    } label: {
                                    SummaryCard(summary: summary)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding()
                }
            }
            .ignoresSafeArea()
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showEditWork = true
                } label: {
                    Image(systemName: "pencil")
                        .font(.title3.bold())
                        .foregroundColor(.white)
                }
            }
        }
        .toolbarBackground(.hidden, for: .navigationBar)
        .sheet(isPresented: $showAddSummary) {
            CreateSummaryView(obra: obra)
        }
        .sheet(isPresented: $showEditWork) {
            EditWorkView(obra: obra)
        }
    }
}


#Preview {
    NavigationStack {
        WorkView(obra: mockObras[0])
    }
}
