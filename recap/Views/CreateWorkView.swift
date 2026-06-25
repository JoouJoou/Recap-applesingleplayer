import SwiftUI
import PhotosUI
import SwiftData

struct CreateWorkView: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var name = ""
    @State private var synopsis = ""
    @State private var chapters = ""
    @State private var currentChapter = ""

    @State private var selectedType: WorkType = .anime
    @State private var selectedStatus: WorkStatus = .watching

    @State private var isOnGoing: Bool = true

    @State private var selectedPhoto: PhotosPickerItem?
    @State private var selectedImage: UIImage?

    func saveWork() {

        guard let chaptersInt = Int(chapters),
              let currentInt = Int(currentChapter) else {
            return
        }

        let newWork = Obra(
            name: name,
            chapters: chaptersInt,
            currentChapter: currentInt,
            synopsis: synopsis,
            type: selectedType,
            onGoing: isOnGoing,
            status: selectedStatus,
            imageData: selectedImage?.jpegData(compressionQuality: 0.8)
        )

        modelContext.insert(newWork)

        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Erro ao salvar obra:", error)
        }
    }

    var body: some View {

        ZStack {

            LinearGradient(
                colors: [
                    Color(hex: "#2A245A"),
                    Color(hex: "#060B1F")
                ],
                startPoint: .top,
                endPoint: .bottom
            )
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

                        Text("Nova Obra")
                            .font(.system(size: 38, weight: .bold))
                            .foregroundColor(.white)

                        Spacer()

                        Button {
                            saveWork()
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
                                text: $name
                            )

                            divider()

                            GlassField(
                                placeholder: "Número de Capítulos Totais",
                                text: $chapters
                            )
                            .keyboardType(.numberPad)

                            divider()

                            GlassField(
                                placeholder: "Capítulo Atual (pessoal)",
                                text: $currentChapter
                            )
                            .keyboardType(.numberPad)

                            divider()

                            TextField(
                                "Sinopse",
                                text: $synopsis,
                                axis: .vertical
                            )
                            .foregroundColor(.white)
                            .lineLimit(6...10)
                            .padding()
                        }
                    }

                    VStack(spacing: 16) {

                        ZStack {
                            RoundedRectangle(cornerRadius: 28)
                                .fill(Color.white.opacity(0.08))

                            if let selectedImage {
                                Image(uiImage: selectedImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: UIScreen.main.bounds.width - 40, height: 220)
                                    .clipped()
                            } else {
                                Image(systemName: "photo")
                                    .font(.system(size: 40))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                        }
                        .frame(height: 220)
                        .clipShape(RoundedRectangle(cornerRadius: 28))

                        PhotosPicker(
                            selection: $selectedPhoto,
                            matching: .images
                        ) {
                            HStack {
                                Text("Adicionar imagem...")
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
                    GlassCard {
                        HStack {
                            Text("Tipo")
                                .foregroundColor(.white)

                            Spacer()

                            Picker("", selection: $selectedType) {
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

                            Picker("", selection: $selectedStatus) {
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
                            title: isOnGoing ? "Em andamento" : "Finalizada",
                            isOn: $isOnGoing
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
        CreateWorkView()
    }
}
