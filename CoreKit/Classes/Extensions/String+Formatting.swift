//
//  String+Formatting.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 7/20/23.
//

import Foundation

extension String {
    
    public var wholeNumber: String {
        return filter { $0.isWholeNumber }
    }
    
    public var integer: Int? {
        let numberFormatter = NumberFormatter()
        return numberFormatter.number(from: wholeNumber)?.intValue
    }
    
    public var double: Double? {
        let numberFormatter = NumberFormatter()
        numberFormatter.decimalSeparator = ","
        let numberString = replacingOccurrences(of: ".", with: ",").replacingOccurrences(of: " ", with: "")
        return numberFormatter.number(from: numberString)?.doubleValue
    }
    
    public var decimal: Decimal? {
        let numberString = replacingOccurrences(of: ",", with: ".").replacingOccurrences(of: " ", with: "")
        return Decimal(string: numberString)?.roundedDecimal(to: 8) ?? 0
    }
    
    public var firstPartOfSymbolCode: String? {
        return components(separatedBy: "/").first
    }
    
    public var lastPartOfSymbolCode: String? {
        return components(separatedBy: "/").last
    }
    
    public var requisites: String {
        if contains("https://sci.interkassa.com") {
            return CoreKit.localized("requisites_pay")
        } else {
            return self
        }
    }
    
    public func capitalizingFirstLetter() -> String {
        return prefix(1).uppercased() + self.lowercased().dropFirst()
    }
    
    public func number(maxDigits: Int, isNegative: Bool) -> String {
        guard isNegative ? self != "-" : true else {
            return self
        }
        
        let characterSet = CharacterSet(charactersIn: "-.,")
        let trimmingCharactersSet = CharacterSet.decimalDigits.union(characterSet)
        var trimmedString = trimmingCharacters(in: trimmingCharactersSet.inverted)
        trimmedString = trimmedString.replacingOccurrences(of: ".", with: ",")
        
        let componentsSeparatorCharacterSet = CharacterSet(charactersIn: ",")
        let components = trimmedString.components(separatedBy: componentsSeparatorCharacterSet)
        
        if components.count >= 2 {
            let wholeValue = components[0]
            let decimalValue = components[1].prefix(maxDigits)
            return wholeValue + "," + decimalValue
        } else if let decimalValue = trimmedString.decimal {
            return decimalValue.currency(minDigits: 0, code: nil)
        } else {
            return ""
        }
    }
    
    public func phoneNumber(prefix: Bool = false) -> String {
        let cleanPhoneNumber = components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
        
        var mask = ""
        if prefix {
            if cleanPhoneNumber.count == 10 {
                mask = "XX XXXX-XXXX"
            } else if cleanPhoneNumber.count == 11 {
                mask = "X XXX XXX-XX-XX"
            } else if cleanPhoneNumber.count == 12 {
                mask = "XX XX XXXX-XXXX"
            } else {
                return cleanPhoneNumber
            }
        } else {
            if cleanPhoneNumber.count <= 10 {
                mask = "XXX XXX-XX-XX"
            } else {
                return cleanPhoneNumber
            }
        }
        
        var result = ""
        var index = cleanPhoneNumber.startIndex
        for ch in mask {
            if index == cleanPhoneNumber.endIndex {
                break
            }
            if ch == "X" {
                result.append(cleanPhoneNumber[index])
                index = cleanPhoneNumber.index(after: index)
            } else {
                result.append(ch)
            }
        }
        
        return result
    }
    
}
