//
//  Optional.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 8/7/23.
//

import Foundation

extension Optional where Wrapped == Decimal {
    
    public var unwrapped: Decimal {
        return self ?? 0
    }
    
    public var nsDecimalNumber: NSDecimalNumber {
        return NSDecimalNumber(decimal: unwrapped)
    }
    
}

extension Optional where Wrapped == Double {
    
    public var unwrapped: Double {
        return self ?? 0
    }
    
    public var nsDecimalNumber: NSDecimalNumber {
        return NSDecimalNumber(value: unwrapped)
    }
    
}

extension Optional where Wrapped == Int {
    
    public var unwrapped: Int {
        return self ?? 0
    }
    
    public var integer64: Int64 {
        return Int64(unwrapped)
    }
    
}
