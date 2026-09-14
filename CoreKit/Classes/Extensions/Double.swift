//
//  Double.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 13.04.2018.
//  Copyright © 2018 CoreKit. All rights reserved.
//

import Foundation

extension Double {
    
    public var decimalValue: Decimal {
        return Decimal(self)
    }
    
    public var whole: String {
        return decimalValue.whole
    }
    
    public var percent: String {
        return decimalValue.percent
    }
    
    public var date: Date {
        return Date(timeIntervalSince1970: self)
    }
    
    public func currency(minDigits: Int? = nil, code: String) -> String {
        return decimalValue.currency(minDigits: minDigits, code: code)
    }
    
    public func cryptocurrency(minDigits: Int? = nil, code: String?, presentCode: Bool) -> String {
        return decimalValue.cryptocurrency(minDigits: minDigits, code: code, presentCode: presentCode)
    }
    
    public func toString(minDigits: Int = 2, maxDigits: Int, postfix: String? = nil) -> String {
        return decimalValue.toString(minDigits: minDigits, maxDigits: maxDigits, postfix: postfix)
    }
    
}
