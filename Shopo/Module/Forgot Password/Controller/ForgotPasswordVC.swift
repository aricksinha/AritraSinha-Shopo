//
//  ForgotPasswordVC.swift
//  Shopo
//
//  Created by Aritra on 17/11/24.
//

import UIKit

class ForgotPasswordVC: UIViewController {
    //MARK: - Properties
    private let forgotPasswordView = ForgotPasswordView()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        forgotPasswordView.delegate = self
        configureNavBar()
    }
    
    override func loadView() {
        super.loadView()
        view.addSubview(forgotPasswordView)
        forgotPasswordView.fillSuperView()
    }
    
    private func configureNavBar() {
        view.backgroundColor = .systemBackground
        self.navigationItem.setHidesBackButton(true, animated: true)
    }
}

extension ForgotPasswordVC: ForgotPasswordProtocol {
    func didTapSubmitButton() {
        
    }
    
    func didTapSignInButton() {
        
    }
}
