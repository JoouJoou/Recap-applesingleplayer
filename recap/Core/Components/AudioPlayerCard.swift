import SwiftUI
import AVFoundation

struct AudioPlayerCard: View {
    
    let audioData: Data?
    
    @State private var audioDelegate = AudioPlayerDelegate()
    @State private var player: AVAudioPlayer?
    
    @State private var isPlaying = false
    
    var body: some View {
        
        GlassCard {
            
            HStack(spacing: 14) {
                
                Button {
                    isPlaying ? stopAudio() : playAudio()
                } label: {
                    
                    Image(systemName: isPlaying ? "stop.fill" : "play.fill")
                        .font(.title3.bold())
                        .foregroundColor(.white)
                        .frame(width: 52, height: 52)
                        .glassEffect(
                            .regular.tint(.buttonColor),
                            in: .circle
                        )
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    
                    Text("Resumo em áudio")
                        .foregroundColor(.white)
                        .font(.headline)
                    
                    Text(
                        isPlaying
                        ? "Reproduzindo..."
                        : "Toque para ouvir"
                    )
                    .foregroundColor(.white.opacity(0.7))
                    .font(.subheadline)
                }
                
                Spacer()
            }
            .padding()
        }
        .onAppear {
            audioDelegate.onFinish = {
                isPlaying = false
            }
        }
    }
    
    func playAudio() {
        
        guard let audioData else { return }
        
        do {
            player = try AVAudioPlayer(data: audioData)
            player?.delegate = audioDelegate
            player?.play()
            
            isPlaying = true
            
        } catch {
            print("Erro ao reproduzir áudio:", error)
        }
    }
    
    func stopAudio() {
        player?.stop()
        isPlaying = false
    }
}

class AudioPlayerDelegate: NSObject, AVAudioPlayerDelegate {
    
    var onFinish: (() -> Void)?
    
    func audioPlayerDidFinishPlaying(
        _ player: AVAudioPlayer,
        successfully flag: Bool
    ) {
        onFinish?()
    }
}

#Preview {
    
    ZStack {
        
        LinearGradient.appBackground
            .ignoresSafeArea()
        
        AudioPlayerCard(
            audioData: nil
        )
        .padding()
    }
}
