//
//  TimeFormatting.swift
//  ClockApp
//
//  Created by Yashraj Singh on 9/11/25.
//

import Foundation

/// Formats TimeInterval for UI display: MM:SS:ms (ms = milliseconds).
enum TimeFormatting {
    static func mmSSms(_ t: TimeInterval) -> String {
        let totalMilliseconds = Int((t * 1000).rounded())
        let minutes = (totalMilliseconds / 1000) / 60
        let seconds = (totalMilliseconds / 1000) % 60
        let milliseconds = totalMilliseconds % 1000
        return String(format: "%02d:%02d:%03d", minutes, seconds, milliseconds)
    }
}
