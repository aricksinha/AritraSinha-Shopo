//
//  LoginVC.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

class LoginVC: UIViewController {

   //MARK: - Properties
    var viewModel: LoginViewModel = .init()
    private let loginView = LoginView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loginView.delegate = self
    }
    
    override func loadView() {
        self.view = UIView()
        view.addSubview(loginView)
        loginView.fillSuperView()
    }
}

// Handling LoginView Tap Events via delegates
extension LoginVC: LoginViewProtocol {
    func signInTapped() {
        guard let email = loginView.emailTextField.text,
              let password = loginView.passwordTextField.text else{
            presentAlert(alertType: LoginAlert.emailAndPassword)
            return
        }
        
        guard email.isValidEmail() else {
            presentAlert(alertType: LoginAlert.invalidEmail)
            return
        }
        viewModel.login(email: email, password: password) { resultType in
            switch resultType {
            case .success:
                presentAlert(alertType: LoginAlert.loginSuccess)
                let tabBarController = TabBarController()
                navigationController?.navigationBar.isHidden = true // hides the default navigation bar
                self.navigationController?.pushViewController(tabBarController, animated: true)
            case .failure(let error):
                presentAlert(alertType: LoginAlert.invalidEmail)
            }
           
        }
    }
    
    func signUpTapped() {
        let registerVC = RegisterVC()
        self.navigationController?.pushViewController(registerVC, animated: true)
    }
    
    func forgotPasswordTapped() {
        let forgotPasswordVC = ForgotPasswordVC()
        self.navigationController?.pushViewController(forgotPasswordVC, animated: true)
    }
}

