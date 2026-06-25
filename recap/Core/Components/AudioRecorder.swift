import SwiftUI
import AVFoundation

struct AudioRecorder: View {
    
    @Binding var audioData: Data?
    
    @State private var recorder: AVAudioRecorder?
    @State private var player: AVAudioPlayer?
    @State private var audioDelegate = AudioRecorderDelegate()
    
    @State private var isRecording = false
    @State private var isPlaying = false
    @State private var audioURL: URL?
    
    var body: some View {
        
        VStack(spacing: 16) {
            
            Button {
                isRecording ? stopRecording() : startRecording()
            } label: {
                Image(systemName: isRecording ? "stop.fill" : "mic.fill")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                    .frame(width: 64, height: 64)
                    .glassEffect(
                        .regular.tint(.buttonColor),
                        in: .circle
                    )
            }
            
            Text(isRecording ? "Gravando..." : "Gravar áudio")
                .font(.headline)
                .foregroundColor(.white)
            
            if audioData != nil {
                
                Button {
                    isPlaying ? stopPlaying() : playAudio()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: isPlaying ? "stop.fill" : "play.fill")
                        
                        Text(isPlaying ? "Parar" : "Ouvir gravação")
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .glassEffect(
                        .regular.tint(.white.opacity(0.08)),
                        in: .capsule
                    )
                }
            }
        }
        .frame(maxWidth: .infinity)
        .onAppear {
            audioDelegate.onFinish = {
                isPlaying = false
            }
        }
    }
    
    func startRecording() {
        let session = AVAudioSession.sharedInstance()
        
        do {
            try session.setCategory(.playAndRecord, mode: .default)
            try session.setActive(true)
            
            let url = FileManager.default.temporaryDirectory
                .appendingPathComponent(UUID().uuidString + ".m4a")
            
            audioURL = url
            
            let settings: [String: Any] = [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                AVSampleRateKey: 12000,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]
            
            recorder = try AVAudioRecorder(url: url, settings: settings)
            recorder?.record()
            
            audioData = nil
            player = nil
            isPlaying = false
            isRecording = true
            
        } catch {
            print("Erro ao iniciar gravação:", error)
        }
    }
    
    func stopRecording() {
        recorder?.stop()
        isRecording = false
        
        guard let audioURL else { return }
        
        do {
            audioData = try Data(contentsOf: audioURL)
        } catch {
            print("Erro ao carregar áudio:", error)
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
    
    func stopPlaying() {
        player?.stop()
        isPlaying = false
    }
}

class AudioRecorderDelegate: NSObject, AVAudioPlayerDelegate {
    
    var onFinish: (() -> Void)?
    
    func audioPlayerDidFinishPlaying(
        _ player: AVAudioPlayer,
        successfully flag: Bool
    ) {
        onFinish?()
    }
}

#Preview {
    
    struct PreviewWrapper: View {
        
        @State private var audioData: Data? = nil
        
        var body: some View {
            
            ZStack {
                
                LinearGradient.appBackground
                    .ignoresSafeArea()
                
                AudioRecorder(audioData: $audioData)
            }
        }
    }
    
    return PreviewWrapper()
}
