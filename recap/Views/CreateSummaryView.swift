import SwiftUI
import PhotosUI
import SwiftData

struct CreateSummaryView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @Bindable var obra: Obra
    
    @State private var title = ""
    @State private var content = ""
    
    @State private var startChapterText = ""
    @State private var endChapterText = ""
    
    @State private var selectedType: SummaryType = .text
    
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    
    @State private var audioData: Data?
    
    var body: some View {
        
        ZStack {
            
            LinearGradient.appBackground
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                VStack(spacing: 28) {
                    
                    HStack {
                        
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.title2)
                                .foregroundColor(.white.opacity(0.9))
                                .frame(width: 54, height: 54)
                                .background(Color.white.opacity(0.12))
                                .clipShape(Circle())
                        }
                        
                        Spacer()
                        
                        Text("Novo Resumo")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Button {
                            saveSummary()
                        } label: {
                            Image(systemName: "checkmark")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                                .frame(width: 54, height: 54)
                                .glassEffect(
                                    .regular.tint(.buttonColor),
                                    in: .circle
                                )
                        }
                    }
                    
                    GlassCard {
                        VStack(spacing: 0) {
                            
                            GlassField(
                                placeholder: "Título",
                                text: $title
                            )
                            
                            divider()
                            
                            TextField(
                                "Conteúdo do resumo",
                                text: $content,
                                axis: .vertical
                            )
                            .foregroundColor(.white)
                            .lineLimit(8...14)
                            .padding()
                            .disabled(selectedType == .audio)
                            .opacity(selectedType == .audio ? 0.35 : 1)
                        }
                    }
                    
                    GlassCard {
                        VStack(spacing: 0) {
                            
                            GlassField(
                                placeholder: "Capítulo inicial",
                                text: $startChapterText
                            )
                            .keyboardType(.numberPad)
                            
                            divider()
                            
                            GlassField(
                                placeholder: "Capítulo final",
                                text: $endChapterText
                            )
                            .keyboardType(.numberPad)
                        }
                    }
                    
                    GlassCard {
                        HStack {
                            Text("Tipo")
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Picker("", selection: $selectedType) {
                                ForEach(SummaryType.allCases, id: \.self) { type in
                                    Text(type.displayName)
                                        .tag(type)
                                }
                            }
                            .tint(.white.opacity(0.7))
                        }
                        .padding()
                    }
                    
                    VStack(spacing: 16) {
                        
                        if let selectedImage {
                            Image(uiImage: selectedImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: UIScreen.main.bounds.width - 40, height: 220)
                                .clipped()
                                .clipShape(RoundedRectangle(cornerRadius: 28))
                        } else {
                            RoundedRectangle(cornerRadius: 28)
                                .fill(Color.white.opacity(0.08))
                                .frame(height: 220)
                                .overlay {
                                    Image(systemName: selectedType.icon)
                                        .font(.system(size: 42))
                                        .foregroundColor(.white.opacity(0.6))
                                }
                        }
                        
                        PhotosPicker(
                            selection: $selectedPhoto,
                            matching: .images
                        ) {
                            HStack {
                                Text("Adicionar imagem opcional...")
                                    .foregroundColor(.white.opacity(0.9))
                                
                                Spacer()
                                
                                Image(systemName: "plus")
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            .padding()
                            .background(Color.white.opacity(0.08))
                            .clipShape(Capsule())
                        }
                    }
                    
                    if selectedType == .audio {
                        GlassCard {
                            VStack(alignment: .leading, spacing: 16) {
                                
                                AudioRecorder(audioData: $audioData)
                                
                                if audioData != nil {
                                    Text("Áudio salvo. Grave novamente para substituir.")
                                        .font(.caption)
                                        .foregroundColor(.white.opacity(0.6))
                                }
                            }
                            .padding()
                        }
                    }
                }
                .padding(20)
            }
        }
        .preferredColorScheme(.dark)
        .onChange(of: selectedPhoto) {
            Task {
                if let data = try? await selectedPhoto?.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data) {
                    selectedImage = uiImage
                }
            }
        }
    }
    
    func saveSummary() {
        
        guard let startChapter = Int(startChapterText),
              let endChapter = Int(endChapterText) else {
            return
        }
        
        let summary = Summary(
            startChapter: startChapter,
            endChapter: endChapter,
            title: title,
            content: selectedType == .text ? content : nil,
            type: selectedType,
            imageData: selectedImage?.jpegData(compressionQuality: 0.8),
            audioData: selectedType == .audio ? audioData : nil
        )
        
        obra.summaries.append(summary)
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Erro ao salvar resumo:", error)
        }
    }
    
    func divider() -> some View {
        Rectangle()
            .fill(Color.white.opacity(0.08))
            .frame(height: 1)
            .padding(.horizontal)
    }
}

#Preview {
    NavigationStack {
        CreateSummaryView(obra: mockObras[0])
    }
}
