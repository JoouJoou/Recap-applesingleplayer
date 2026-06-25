import SwiftUI
import PhotosUI
import SwiftData

struct EditWorkView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @Bindable var obra: Obra
    
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    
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
                                .foregroundColor(.white)
                                .frame(width: 54, height: 54)
                                .background(Color.white.opacity(0.12))
                                .clipShape(Circle())
                        }
                        
                        Spacer()
                        
                        Text("Editar Obra")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Button {
                            dismiss()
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
                            
                        } else {
                            
                            WorkImage(obra: obra)
                                .scaledToFill()
                                .frame(width: UIScreen.main.bounds.width - 40, height: 220)
                                .clipped()
                                .clipShape(RoundedRectangle(cornerRadius: 28))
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
                                text: $obra.name
                            )
                            
                            divider()
                            
                            TextField(
                                "Sinopse",
                                text: $obra.synopsis,
                                axis: .vertical
                            )
                            .foregroundColor(.white)
                            .lineLimit(6...10)
                            .padding()
                        }
                    }
                    
                    GlassCard {
                        VStack(spacing: 0) {
                            
                            Stepper(
                                "Capítulos totais: \(obra.chapters)",
                                value: $obra.chapters,
                                in: 0...9999
                            )
                            .foregroundColor(.white)
                            .padding()
                            
                            divider()
                            
                            Stepper(
                                "Capítulo atual: \(obra.currentChapter)",
                                value: $obra.currentChapter,
                                in: 0...obra.chapters
                            )
                            .foregroundColor(.white)
                            .padding()
                        }
                    }
                    
                    GlassCard {
                        HStack {
                            Text("Tipo")
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Picker("", selection: $obra.type) {
                                ForEach(WorkType.allCases, id: \.self) { type in
                                    Text("\(type.emoji) \(type.displayName)")
                                        .tag(type)
                                }
                            }
                            .tint(.white.opacity(0.7))
                        }
                        .padding()
                    }
                    
                    GlassCard {
                        HStack {
                            Text("Status pessoal")
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Picker("", selection: $obra.status) {
                                ForEach(WorkStatus.allCases, id: \.self) { status in
                                    Text(status.displayName)
                                        .tag(status)
                                }
                            }
                            .tint(.white.opacity(0.7))
                        }
                        .padding()
                    }
                    
                    GlassCard {
                        SettingToggleRow(
                            title: obra.onGoing ? "Em andamento" : "Finalizada",
                            isOn: $obra.onGoing
                        )
                        .padding(.horizontal)
                        .padding(.vertical, 8)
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
                    obra.imageData = uiImage.jpegData(compressionQuality: 0.8)
                    obra.image = nil
                }
            }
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
        EditWorkView(obra: mockObras[0])
    }
    .modelContainer(for: Obra.self, inMemory: true)
}
