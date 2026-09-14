//
//  Int.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 13.04.2018.
//  Copyright © 2018 CoreKit. All rights reserved.
//

import Foundation

extension Int {
    
    public var decimal: Decimal {
        return NSNumber(integerLiteral: self).decimalValue
    }
    
    public var date: Date {
        return Date(timeIntervalSince1970: TimeInterval(self / 1000))
    }
    
    public func formatCurrency(_ number: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 0
        formatter.groupingSeparator = ","
        formatter.locale = Locale(identifier: "en_US")
        formatter.usesGroupingSeparator = true
        if number < 0 {
            // Для отрицательных чисел перемещаем знак минус перед знак доллара
            let absValue = abs(number)
            let formattedAbsValue = formatter.string(from: NSNumber(value: absValue)) ?? "$0"
            return "-\(formattedAbsValue)"
        } else {
            return formatter.string(from: NSNumber(value: number)) ?? "$0"
        }
    }
}
