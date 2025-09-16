//
//  LapStorage.swift
//  ClockApp
//
//  Created by Yashraj Singh on 9/11/25.
//

import Foundation

struct LapStorage: Equatable, Codable {
    
    var laps: [Lap] = []
    
    var totalTime: TimeInterval {
        var totalTime = 0.0
        
        for lap in laps{
            totalTime += lap.elapsedTime
        }
        return totalTime
    }

       /// Insert newest lap at the top.
    mutating func addLap(elapsed: TimeInterval,
                        named name: String? = nil,
                        at date: Date = Date()) {
        let lap = Lap(timestamp: date, elapsed: elapsed, name: name)
        laps.insert(lap, at: 0)
    }

    mutating func removeLap(id: UUID) {
        var i = 0
           for lap in laps{
            if lap.id == id{
                laps.remove(at: i)
            }
            i+=1
        }
    }

    mutating func clear() {
        laps.removeAll()
    }
    
    
    
}
