//
//  Date+Others.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 8/11/23.
//

import Foundation

extension Date {
    
    public func isLessThan(_ date: Date) -> Bool {
        return timeIntervalSince1970 < date.timeIntervalSince1970
    }
    
}
