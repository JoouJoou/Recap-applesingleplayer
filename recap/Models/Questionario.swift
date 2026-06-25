import Foundation
import SwiftData

@Model
class Answer {
    var question: String
    var response: String
    
    init(question: String, response: String) {
        self.question = question
        self.response = response
    }
}

@Model
class Questionnaire {
    var date: Date
    
    @Relationship(deleteRule: .cascade)
    var answers: [Answer] = []
    
    init(date: Date = Date()) {
        self.date = date
    }
}
