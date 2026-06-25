import Foundation

let mockObras: [Obra] = [
    
    Obra(
        name: "One Piece",
        chapters: 1150,
        currentChapter: 340,
        synopsis: "Luffy parte em busca do One Piece.",
        type: .manga,
        onGoing: true,
        status: .watching,
        image: "onepiece"
    ),
    
    Obra(
        name: "Breaking Bad",
        chapters: 62,
        currentChapter: 20,
        synopsis: "Um professor entra no mundo do crime.",
        type: .series,
        onGoing: false,
        status: .completed,
        image: "breakingbad"
    ),
    
    Obra(
        name: "Berserk",
        chapters: 380,
        currentChapter: 120,
        synopsis: "Fantasia medieval sombria.",
        type: .manga,
        onGoing: true,
        status: .watching,
        image: "berserk"
    ),
    
    Obra(
        name: "Interstellar",
        chapters: 1,
        currentChapter: 1,
        synopsis: "Exploração espacial e relatividade.",
        type: .movie,
        onGoing: false,
        status: .completed,
        image: "interstellar"
    ),
    
    Obra(
        name: "Attack on Titan",
        chapters: 139,
        currentChapter: 80,
        synopsis: "Humanidade luta contra titãs gigantes.",
        type: .anime,
        onGoing: false,
        status: .paused,
        image: "aot"
    ),
    
    Obra(
        name: "The Last of Us",
        chapters: 1,
        currentChapter: 1,
        synopsis: "Sobrevivência em um mundo pós-apocalíptico.",
        type: .game,
        onGoing: false,
        status: .completed,
        image: "tlou"
    ),
    
    Obra(
        name: "Vagabond",
        chapters: 327,
        currentChapter: 200,
        synopsis: "A jornada filosófica de Miyamoto Musashi.",
        type: .manga,
        onGoing: true,
        status: .watching,
        image: "vagabond"
    ),
    
    Obra(
        name: "Dark",
        chapters: 26,
        currentChapter: 10,
        synopsis: "Mistérios temporais conectam gerações.",
        type: .series,
        onGoing: false,
        status: .paused,
        image: "dark"
    ),
    
    Obra(
        name: "Your Name",
        chapters: 1,
        currentChapter: 1,
        synopsis: "Dois jovens conectados através do tempo.",
        type: .movie,
        onGoing: false,
        status: .completed,
        image: "yourname"
    ),
    
    Obra(
        name: "The Witcher 3",
        chapters: 1,
        currentChapter: 1,
        synopsis: "Geralt caça monstros em um mundo brutal.",
        type: .game,
        onGoing: false,
        status: .dropped,
        image: "witcher3"
    ),
    
    Obra(
        name: "Harry Potter",
        chapters: 7,
        currentChapter: 3,
        synopsis: "Um jovem descobre ser um bruxo.",
        type: .book,
        onGoing: false,
        status: .watching,
        image: "harrypotter"
    ),
    
    Obra(
        name: "Spider-Man",
        chapters: 250,
        currentChapter: 90,
        synopsis: "Peter Parker enfrenta o peso de ser herói.",
        type: .comic,
        onGoing: true,
        status: .paused,
        image: "spiderman"
    )
]
