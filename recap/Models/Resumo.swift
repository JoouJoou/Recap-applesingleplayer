import Foundation
import SwiftData

enum SummaryType: String, Codable, CaseIterable {
    case text
    case audio
    
    var displayName: String {
        switch self {
        case .text:
            return "Texto"
        case .audio:
            return "Áudio"
        }
    }
    
    var icon: String {
        switch self {
        case .text:
            return "doc.text"
        case .audio:
            return "waveform"
        }
    }
}

@Model
class Summary {
    
    var id: UUID
    
    var startChapter: Int
    var endChapter: Int
    
    var title: String
    var content: String?
    
    var type: SummaryType
    
    var imageData: Data?
    var audioData: Data?
    
    var createdAt: Date
    
    init(
        id: UUID = UUID(),
        startChapter: Int,
        endChapter: Int,
        title: String,
        content: String? = nil,
        type: SummaryType,
        imageData: Data? = nil,
        audioData: Data? = nil,
        createdAt: Date = .now
    ) {
        self.id = id
        self.startChapter = startChapter
        self.endChapter = endChapter
        self.title = title
        self.content = content
        self.type = type
        self.imageData = imageData
        self.audioData = audioData
        self.createdAt = createdAt
    }
}
