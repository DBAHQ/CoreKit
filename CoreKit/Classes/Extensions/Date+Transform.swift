//
//  Date+Transofrm.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 8/8/23.
//

import Foundation

extension Date {
    
    // MARK: - Transform Properties
    
    public var startOfDay: Date {
        return Calendar.current.startOfDay(for: self)
    }
    public var endOfDay: Date {
        var components = dateComponents([.year, .month, .day, .hour, .minute, .second])
        components.hour = 23
        components.minute = 59
        components.second = 59
        return Calendar.current.date(from: components) ?? self
    }
    public var firstDayOfMonth: Date {
        let components = Calendar.current.dateComponents([.year, .month], from: self)
        return Calendar.current.date(from: components) ?? self
    }
    public var endDayOfMonth: Date {
        var components = Calendar.current.dateComponents([.year, .month], from: self)
        components.day = daysInCurrentMonth
        return Calendar.current.date(from: components) ?? self
    }
    public var daysInCurrentMonth: Int {
        let range = Calendar.current.range(of: .day, in: .month, for: self) ?? .init(0...0)
        return range.count
    }
    public var weeksInCurrentMonth: Int {
        let range = Calendar.current.range(of: .weekOfMonth, in: .month, for: self) ?? .init(0...0)
        return range.count
    }
    
    // MARK: - Transform Methods
    
    public func dateComponents(_ components: Set<Calendar.Component>) -> DateComponents {
        return Calendar.current.dateComponents(components, from: self)
    }
    
    public func set(day: Int) -> Date {
        return Calendar.current.date(byAdding: .day, value: day, to: self) ?? self
    }
    
    public func set(hour: Int, minute: Int, second: Int) -> Date {
        return Calendar.current.date(bySettingHour: hour, minute: minute, second: second, of: self) ?? self
    }
    
    public func set(month: Int) -> Date {
        return Calendar.current.date(bySetting: .month, value: month, of: self) ?? self
    }
    
}
