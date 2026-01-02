//
//  RegisterVC.swift
//  Shopo
//
//  Created by Aritra on 17/11/24.
//

import UIKit

class RegisterVC: UIViewController { 
    //MARK: - Properties
    private let registerView = RegisterView()
    
    //MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        registerView.delegate = self
        configureNavBar()
    }
    
    override func loadView() {
        super.loadView()
        view.addSubview(registerView)
        registerView.fillSuperView()
    }
    
    func configureNavBar() {
        view.backgroundColor = .systemBackground
        self.navigationItem.setHidesBackButton(true, animated: true)
    }
}

extension RegisterVC: RegisterViewProtocol {
    func signUpTapped() {
        
    }
    
    func signInTapped() {
        navigationController?.popToRootViewController(animated: true)
    }
}
