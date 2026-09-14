//
//  Date+Init.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 8/8/23.
//

import Foundation

extension Date {
    
    init?(_ date: String?) {
        if let date = Date(iso: date) {
            self = date
        } else if let date = Date(date: date, format: "yyyy-MM-dd'T'HH:mm:ss.SSSSS") {
            self = date
        } else if let date = Date(date: date, format: "yyyy-MM-dd'T'HH:mm:ss.SSSZZZZZ") {
            self = date
        } else if let date = Date(date: date, format: "yyyy-MM-dd'T'HH:mm:ss.SSXXXXX") {
            self = date
        } else if let date = Date(date: date, format: "yyyy-MM-dd'T'HH:mm:ss.XXXXXXX") {
            self = date
        } else {
            return nil
        }
    }
    
    init?(iso date: String?) {
        guard let date = date else {
            return nil
        }
        
        let formatter = ISO8601DateFormatter()
        formatter.timeZone = .init(secondsFromGMT: 0)
        if let date = formatter.date(from: date) {
            self = date
        } else {
            return nil
        }
    }
    
    init?(date: String?, format: String) {
        guard let date = date else {
            return nil
        }
        
        let formatter = DateFormatter()
        formatter.dateFormat = format
        formatter.calendar = Calendar(identifier: .iso8601)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = .init(secondsFromGMT: 0)
        
        if let date = formatter.date(from: date) {
            self = date
        } else {
            return nil
        }
    }
    
}
