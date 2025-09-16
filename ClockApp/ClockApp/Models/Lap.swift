//
//  Lap.swift
//  ClockApp
//
//  Created by Yashraj Singh on 9/11/25.
//

import Foundation

struct Lap : Identifiable, Codable, Equatable {
    
    let id: UUID
    let timeStamp: Date
    let elapsedTime: TimeInterval
    var lapName: String?
    
    init(id: UUID = UUID(),
             timestamp: Date = Date(),
             elapsed: TimeInterval,
             name: String? = nil) {
            self.id = id
            self.timeStamp = timestamp
            self.elapsedTime = elapsed
            self.lapName = name
        }
}
