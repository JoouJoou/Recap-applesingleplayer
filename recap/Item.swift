//
//  Item.swift
//  recap
//
//  Created by Rogério Alves da Silva Júnior on 18/05/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
