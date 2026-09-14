//
//  NSDecimalNumber.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 09.12.2019.
//  Copyright © 2019 CoreKit. All rights reserved.
//

import Foundation

extension NSDecimalNumber {
        
    public var whole: String {
        return decimalValue.whole
    }
    
    public var percent: String {
        return decimalValue.percent
    }
    
    public func currency(minDigits: Int? = nil, maxDigits: Int? = nil, code: String) -> String {
        return decimalValue.currency(minDigits: minDigits, maxDigits: maxDigits, code: code)
    }
    
    public func cryptocurrency(minDigits: Int? = nil, maxDigits: Int? = nil, code: String?, presentCode: Bool) -> String {
        return decimalValue.cryptocurrency(minDigits: minDigits, maxDigits: maxDigits, code: code, presentCode: presentCode)
    }
    
    public func toString(minDigits: Int = 2, maxDigits: Int, postfix: String? = nil) -> String {
        return decimalValue.toString(minDigits: minDigits, maxDigits: maxDigits, postfix: postfix)
    }
    
}
