//
//  TimeInterval.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 1/19/24.
//

import Foundation

extension TimeInterval {
    
    public func formatTime() -> String {
        let minutes = Int(self) / 60 % 60
        let seconds = Int(self) % 60
        return String(format: "%02i:%02i", minutes, seconds)
    }
    
}
