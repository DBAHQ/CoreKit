//
//  Decimal.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 11.10.2019.
//  Copyright © 2019 CoreKit. All rights reserved.
//

import Foundation

extension Decimal {
    
    // MARK: - Numbers Properties
    
    public var nsDecimalNumber: NSDecimalNumber {
        return NSDecimalNumber(decimal: self)
    }
    public var double: Double {
        return nsDecimalNumber.doubleValue
    }
    public var positive: Decimal {
        return self >= 0 ? self : -self
    }
    public var negative: Decimal {
        return self <= 0 ? self : -self
    }
    public var int: Int {
        return Int(double)
    }
    
    // MARK: - Formatting Properties
    
    public var whole: String {
        toString(minDigits: 0, maxDigits: 0)
    }
    public var percent: String {
        isNormal ? toString(minDigits: 2, maxDigits: 2, postfix: "%") : "0.00%"
    }
    
    // MARK: - Formatting Methods
    
    public func roundedDecimal(to scale: Int, mode: NSDecimalNumber.RoundingMode = .down) -> Decimal {
        var decimal = self
        var result = Decimal()
        NSDecimalRound(&result, &decimal, scale, mode)
        return result
    }
    
    public func currency(minDigits: Int? = nil, maxDigits: Int? = nil, code: String?, locale: Locale? = nil, kFormat: Bool? = nil) -> String {
    if kFormat ?? false {
        let kCount = self > 999 || self < -999 ?
            self > 999999999 || self < -999999999 ? 3 :  // миллиарды
            self > 999999 || self < -999999 ? 2 :         // миллионы
            1 : 0                                         // тысячи
        let amount = self.isNormal ?
            kCount == 3 ? self / 1000000000 :    // деление на миллиард
            kCount == 2 ? self / 1000000 :       // деление на миллион
            kCount == 1 ? self / 1000 : self : 0 // деление на тысячу
        
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ""
        formatter.decimalSeparator = "."
        formatter.roundingMode = .down
        formatter.minimumFractionDigits = 0
        
        // Используем абсолютное значение для определения знаков после запятой
        let absAmount = abs(amount)
        if absAmount < 10 {
            formatter.maximumFractionDigits = 2
        } else if absAmount < 100 {
            formatter.maximumFractionDigits = 1
        } else {
            formatter.maximumFractionDigits = 0
        }
        
        formatter.locale = locale ?? Locale(identifier: "en_US")
        
        if let formattedValue = formatter.string(from: amount as NSNumber) {
            let suffix = kCount == 3 ? "B" : kCount == 2 ? "M" : kCount == 1 ? "K" : ""
            // Добавляем знак доллара, но учитываем отрицательное число
            if amount < 0 {
                return "-$" + formattedValue.trimmingCharacters(in: CharacterSet(charactersIn: "-")) + suffix
            } else {
                return "$" + formattedValue + suffix
            }
        } else {
            let absAmount = abs(amount)
            let formatted = toString(minDigits: 0, maxDigits: absAmount < 10 ? 2 : absAmount < 100 ? 1 : 0)
            let suffix = kCount == 3 ? "B" : kCount == 2 ? "M" : kCount == 1 ? "K" : ""
            // Добавляем знак доллара, но учитываем отрицательное число
            if amount < 0 {
                return "-$" + formatted.trimmingCharacters(in: CharacterSet(charactersIn: "-")) + suffix
            } else {
                return "$" + formatted + suffix
            }
        }
    } else {
        let amount = self.isNormal ? self : 0
        let currency = CoreKit.currency
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = code
        
        let hasFractionalPart = amount != amount.roundedDecimal(to:0)
        
        if !hasFractionalPart {
            formatter.minimumFractionDigits = 0
            formatter.maximumFractionDigits = 0
        } else {
            formatter.minimumFractionDigits = minDigits ?? currency.minimumFractionDigits(for: code)
            
            // Изменяем условие для показа маленьких чисел полностью
            if self != 0 && abs(self) < 0.01 {  // Было 0.0001, меняем на 0.01
                formatter.maximumFractionDigits = 8
            } else {
                formatter.maximumFractionDigits = self < 10 ? maxDigits ?? 2 : maxDigits ?? currency.maximumFractionDigits(for: code)  // Используем maxDigits вместо жестко заданного 2
            }
        }
        
        formatter.locale = locale ?? Locale(identifier: "en_US")
        
        if let formattedValue = formatter.string(from: amount as NSNumber) {
            return formattedValue.trimmingCharacters(in: CharacterSet(charactersIn: "US"))
        } else {
            return toString(minDigits: hasFractionalPart ? (minDigits ?? currency.minimumFractionDigits(for: code)) : 0,
                            maxDigits: hasFractionalPart ? (maxDigits ?? currency.maximumFractionDigits(for: code)) : 0,
                            postfix: currency.symbol(for: code))
        }
    }
}


    private func rounded(_ scale: Int) -> Decimal {
        var result = Decimal()
        var copy = self
        NSDecimalRound(&result, &copy, scale, .plain)
        return result
    }
    
    public func cryptocurrency(minDigits: Int? = nil, maxDigits: Int? = nil, code: String?, presentCode: Bool) -> String {
        let currency = CoreKit.currency
        return toString(minDigits: minDigits ?? currency.minimumFractionDigits(for: code), maxDigits: maxDigits ?? currency.maximumFractionDigits(for: code), postfix: presentCode ? code : nil)
    }
    
    public func toString(minDigits: Int = 2, maxDigits: Int, postfix: String? = nil) -> String {
        let amount = self.isNormal ? self : 0
        let formatter = NumberFormatter()
        formatter.minimumFractionDigits = minDigits
        formatter.maximumFractionDigits = maxDigits
        formatter.groupingSeparator = ","
        formatter.decimalSeparator = "."
        formatter.roundingMode = .halfDown
        formatter.numberStyle = .decimal
        
        guard let formatted = formatter.string(from: amount as NSNumber) else {
            return ""
        }
        
        if let postfixValue = postfix {
            return "\(formatted) \(postfixValue)"
        } else {
            return formatted
        }
    }
    
}
