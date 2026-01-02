//
//  LoginViewModel.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import Foundation

final class LoginViewModel {
    func login(email: String, password: String, completion: (ResultType) -> Void) {
        if email == "aricksinha83@gmail.com" && password == "1234" {
            completion(.success)
        } else {
            completion(.failure(error: "Wrong Password or email"))
        }
    }
}
