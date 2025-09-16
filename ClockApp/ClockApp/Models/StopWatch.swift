//
//  StopWatch.swift
//  ClockApp
//
//  Created by Yashraj Singh on 9/11/25.
//

import Foundation

struct StopWatch: Equatable, Codable {
    
    var isRunning: Bool = false
    var timeElapsed: TimeInterval = 0
    var startDate: Date?
    
    
    mutating func start(at date: Date = Date()) {
        guard !isRunning else {return}
        isRunning = true
        startDate = date
    }
    
    mutating func stop(at date: Date = Date()) {
        guard isRunning, let start = startDate else {return}
        timeElapsed += date.timeIntervalSince(start)
        isRunning = false
        startDate = nil
    }
    
    mutating func reset(){
        isRunning = false
        timeElapsed = 0
        startDate = nil
    }
    
    func elapsed(at date: Date = Date()) -> TimeInterval {
        if isRunning{
            let started = startDate
            return timeElapsed + date.timeIntervalSince(started!)
        } else {
            return timeElapsed
        }
    }
    
}
