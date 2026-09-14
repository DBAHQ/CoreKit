//
//  Date+Formatte.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 8/8/23.
//

import Foundation

extension Date {
    
    // MARK: - Properties
    
    private var calendar: Calendar {
        return .current
    }
    
    // MARK: - Methods
    
    public func toString(format: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: self)
    }
    
    public func toString(timeStyle: DateFormatter.Style) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = timeStyle
        return formatter.string(from: self)
    }
    
    public func toString(dateStyle: DateFormatter.Style) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = dateStyle
        return formatter.string(from: self)
    }
    
    public func days(from date: Date) -> Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: date, to: self)
        return abs(components.day ?? 0)
    }
    
    public func daysFromToday() -> Int {
        return days(from: Date())
    }
    
    public func differenceInHoursMinutesSeconds(to date: Date) -> String? {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.hour, .minute, .second], from: self, to: date)

        if let hours = components.hour, let minutes = components.minute, let seconds = components.second {
            return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
        } else {
            return nil
        }
    }
    
    public func formattedDifference(from startDate: Date) -> String? {
        guard let days = Calendar.current.dateComponents([.day], from: startDate, to: self).day else {
            return nil
        }
        
        let dayInSeconds = 24 * 60 * 60
        let timeDifference = timeIntervalSince(startDate).truncatingRemainder(dividingBy: TimeInterval(dayInSeconds))
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute, .second]
        formatter.unitsStyle = .positional
        formatter.zeroFormattingBehavior = [.pad]

        if let timeString = formatter.string(from: timeDifference) {
            return CoreKit.localized("date.daysTo", [days]) + ", \(timeString)"
        } else {
            return nil
        }
    }
    
}
