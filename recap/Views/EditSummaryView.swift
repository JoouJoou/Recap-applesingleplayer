import SwiftUI
import PhotosUI
import SwiftData

struct EditSummaryView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @Bindable var summary: Summary
    
    @State private var startChapterText: String
    @State private var endChapterText: String
    @State private var contentText: String
    
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    
    @State private var audioData: Data?
    @State private var showDeleteAlert = false
    
    init(summary: Summary) {
        self.summary = summary
        
        _startChapterText = State(initialValue: "\(summary.startChapter)")
        _endChapterText = State(initialValue: "\(summary.endChapter)")
        _contentText = State(initialValue: summary.content ?? "")
        _audioData = State(initialValue: summary.audioData)
    }
    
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
                        
                        Text("Editar Resumo")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Button {
                            saveChanges()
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
                    
                    VStack(spacing: 16) {
                        
                        if let selectedImage {
                            Image(uiImage: selectedImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: UIScreen.main.bounds.width - 40, height: 220)
                                .clipped()
                                .clipShape(RoundedRectangle(cornerRadius: 28))
                            
                        } else if let imageData = summary.imageData,
                                  let uiImage = UIImage(data: imageData) {
                            Image(uiImage: uiImage)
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
                                    Image(systemName: summary.type.icon)
                                        .font(.system(size: 42))
                                        .foregroundColor(.white.opacity(0.6))
                                }
                        }
                        
                        PhotosPicker(
                            selection: $selectedPhoto,
                            matching: .images
                        ) {
                            HStack {
                                Text("Alterar imagem...")
                                    .foregroundColor(.white.opacity(0.9))
                                
                                Spacer()
                                
                                Image(systemName: "photo")
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            .padding()
                            .background(Color.white.opacity(0.08))
                            .clipShape(Capsule())
                        }
                    }
                    
                    GlassCard {
                        VStack(spacing: 0) {
                            
                            GlassField(
                                placeholder: "Título",
                                text: $summary.title
                            )
                            
                            divider()
                            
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
                            
                            Picker("", selection: $summary.type) {
                                ForEach(SummaryType.allCases, id: \.self) { type in
                                    Text(type.displayName)
                                        .tag(type)
                                }
                            }
                            .tint(.white.opacity(0.7))
                        }
                        .padding()
                    }
                    
                    if summary.type == .text {
                        
                        GlassCard {
                            TextField(
                                "Conteúdo do resumo",
                                text: $contentText,
                                axis: .vertical
                            )
                            .foregroundColor(.white)
                            .lineLimit(8...14)
                            .padding()
                        }
                        
                    } else {
                        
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
                    
                    Button(role: .destructive) {
                        showDeleteAlert = true
                    } label: {
                        Text("Excluir resumo")
                            .font(.headline)
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red.opacity(0.12))
                            .clipShape(RoundedRectangle(cornerRadius: 18))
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
        .onChange(of: summary.type) {
            if summary.type == .text {
                audioData = nil
            } else {
                contentText = ""
            }
        }
        .alert("Excluir resumo?", isPresented: $showDeleteAlert) {
            Button("Cancelar", role: .cancel) { }
            
            Button("Excluir", role: .destructive) {
                deleteSummary()
            }
        } message: {
            Text("Essa ação não pode ser desfeita.")
        }
    }
    
    func saveChanges() {
        
        guard let startChapter = Int(startChapterText),
              let endChapter = Int(endChapterText) else {
            return
        }
        
        summary.startChapter = startChapter
        summary.endChapter = endChapter
        
        if let selectedImage {
            summary.imageData = selectedImage.jpegData(compressionQuality: 0.8)
        }
        
        if summary.type == .text {
            summary.content = contentText
            summary.audioData = nil
        } else {
            summary.content = nil
            summary.audioData = audioData
        }
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Erro ao editar resumo:", error)
        }
    }
    
    func deleteSummary() {
        modelContext.delete(summary)
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Erro ao excluir resumo:", error)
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
        EditSummaryView(
            summary: Summary(
                startChapter: 7,
                endChapter: 10,
                title: "Resumo dos capítulos 7 ao 10",
                content: "Texto de exemplo",
                type: .text
            )
        )
    }
}
