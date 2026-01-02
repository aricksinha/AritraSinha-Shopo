//
//  String+Ext.swift
//  Shopo
//
//  Created by Aritra on 20/11/24.
//

import Foundation

extension String {
    
    func isValidEmail() -> Bool {
       return validateText(regex: "[A-Z0-9a-z._%+-]+@[A-z0-9.-]+\\.[A-Za-z]{2,4}")
    }
    
    func isValidPassword(password: String) -> Bool {
        return validateText(regex: "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z]).{6,18}$")
    }
    
    func containsDigit() -> Bool {
        return validateText(regex: ".*[0-9]+.*")
    }
    
    func containsUpperCase() -> Bool {
        return validateText(regex: ".*[A-Z]+.*")
    }
    
    func containsLowerCase() -> Bool {
        return validateText(regex: ".*[a-z]+.*")
    }
    
    private func validateText(regex: String) -> Bool {
        let textTest = NSPredicate(format: "SELF MATCHES %@", regex)
        return textTest.evaluate(with: self)
    }
}
