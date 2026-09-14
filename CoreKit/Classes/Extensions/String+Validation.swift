//
//  String+Validation.swift
//  CoreKit
//
//  Created by Bogdan Filippov on 8/8/23.
//

import Foundation

extension String {
    
    public var isValidEmail: Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: self)
    }
    
    public var isValidPassword: Bool {
        return !self.isEmpty && !self.contains(" ")
    }

    public var isValidNickname: Bool {
        let nicknameRegEx = "^[a-zA-Z0-9_-]{3,30}$"
        let nicknameTest = NSPredicate(format:"SELF MATCHES %@", nicknameRegEx)
        return nicknameTest.evaluate(with: self)
    }
    
}
