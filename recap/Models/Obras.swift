import Foundation
import SwiftData

enum WorkType: String, Codable, CaseIterable {
    
    case anime
    case manga
    case book
    case movie
    case series
    case comic
    case game
    
    var displayName: String {
        
        switch self {
        case .anime:
            return "Animes"
        case .manga:
            return "Mangás"
        case .book:
            return "Livros"
        case .movie:
            return "Filmes"
        case .series:
            return "Séries"
        case .comic:
            return "Quadrinhos"
        case .game:
            return "Jogos"
        }
    }
    
    var emoji: String {
        
        switch self {
        case .anime:
            return "🇯🇵"
        case .manga:
            return "📖"
        case .book:
            return "📚"
        case .movie:
            return "🎬"
        case .series:
            return "📺"
        case .comic:
            return "🦸"
        case .game:
            return "🎮"
        }
    }
}

enum WorkStatus: String, Codable, CaseIterable {
    
    case watching
    case paused
    case completed
    case dropped
    
    var displayName: String {
        
        switch self {
        case .watching:
            return "Seguindo"
        case .paused:
            return "Pausado"
        case .completed:
            return "Completo"
        case .dropped:
            return "Abandonado"
        }
    }
}

@Model
class Obra {
    
    var id: UUID
    
    var name: String
    
    var chapters: Int
    
    var currentChapter: Int
    
    var synopsis: String
    
    var type: WorkType
    
    var onGoing: Bool
    
    var status: WorkStatus
    
    var image: String?
        
    var imageData: Data?
    
    var createdAt: Date
    
    @Relationship(deleteRule: .cascade)
    var summaries: [Summary] = []
    
    @Relationship(deleteRule: .cascade)
    var questionnaires: [Questionnaire] = []
    
    init(
        id: UUID = UUID(),
        name: String,
        chapters: Int,
        currentChapter: Int,
        synopsis: String,
        type: WorkType,
        onGoing: Bool,
        status: WorkStatus,
        image: String? = nil,
        imageData: Data? = nil,
        createdAt: Date = .now
    ) {
        self.id = id
        self.name = name
        self.chapters = chapters
        self.currentChapter = currentChapter
        self.synopsis = synopsis
        self.type = type
        self.onGoing = onGoing
        self.status = status
        self.image = image
        self.imageData = imageData
        self.createdAt = createdAt
    }
}
