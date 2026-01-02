//
//  LoginAlert.swift
//  Shopo
//
//  Created by Aritra on 20/11/24.
//

import Foundation

enum LoginAlert: CustomAlertProtocol {
    case emailAndPassword
    case invalidEmail
    case loginSuccess
    
    var title: String { return "Alert!" }
    
    var message: String {
        switch self {
        case .emailAndPassword: return  "Email and Password ?"
        case .invalidEmail: return "Email Invalid"
        case .loginSuccess: return "Entry Successful 🥳"
        }
    }
    
    var buttonTitle: String { return "Ok" }
}
