//
//  LoginView.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

protocol LoginViewProtocol: AnyObject {
    func signInTapped()
    func signUpTapped()
    func forgotPasswordTapped()
}

class LoginView: UIView {
    //MARK: - Properties
    weak var delegate: LoginViewProtocol?
    
    private let headLabel = TitleLabel(text: "Let's sign you in", fontSize: 20)
    lazy var emailTextField: CustomTextField = {
        let textField = CustomTextField(fieldType: .email)
        return textField
    }()
    lazy var passwordTextField: CustomTextField = {
        let textField = CustomTextField(fieldType: .password)
        return textField
    }()
    
    private lazy var forgotPasswordButton = CustomButton( bgColor:.clear,
                                                          color: .productCollectionFavoriteButtonBG,
                                                          title: "Forgot password?",
                                                          fontSize: 16)
    
    private lazy var signInButton = CustomButton( bgColor: .productCollectionFavoriteButtonBG,
                                                  color: .productCollectionFavoriteButtonBG,
                                                  title: "Sign In", fontSize: 22)
    
    private var infoLabel = SecondaryCustomLabel(text: "Don't have an account?",
                                                 fontSize: 16,
                                                 fontWeight: .regular, numberOflines: 1)
    private lazy var signUpButton = CustomButton( bgColor:.clear,
                                                  color: .label,
                                                  title: "Sign Up",
                                                  fontSize: 16)
    private lazy var stackView = CustomStackView(axis: .horizontal, alignment: .center)
    
    //MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: UI Configuration
    private func configureUI() {
        backgroundColor = .systemBackground
        addSubviewsExtension(headLabel,
                             emailTextField,
                             passwordTextField,
                             forgotPasswordButton,
                             signInButton, stackView)
        configureHeadLabel()
        configureTextField()
        configureForgotPasswordButton()
        configureSignInButton()
        configureStackView()
    }
    
    private func configureHeadLabel() {
        headLabel.anchor(top: topAnchor,
                         leading: leadingAnchor,
                         padding: .init(top: 80, left: 20, bottom: 0, right: 0))
    }
    
    private func configureTextField() {
        emailTextField.anchor(top: headLabel.bottomAnchor,
                              leading: leadingAnchor,
                              trailing: trailingAnchor,
                              padding: .init(top: 40, left: 20, bottom: 0, right: 20),
                              size: .init(width: .zero, height: 50))
        passwordTextField.anchor(top: emailTextField.bottomAnchor,
                                 leading: leadingAnchor,
                                 trailing: trailingAnchor,
                                 padding: .init(top: 20, left: 20, bottom: 0, right: 20),
                                 size: .init(width: .zero, height: 50))
    }
    
    private func configureForgotPasswordButton() {
        forgotPasswordButton.tintColor = .systemPurple
        
        forgotPasswordButton.anchor(top: passwordTextField.bottomAnchor,
                                    trailing: passwordTextField.trailingAnchor,
                                    padding: .init(top: 10, left: 0, bottom: 0, right: 0))
        
        forgotPasswordButton.addTarget(self, action: #selector(forgotPasswordTapped), for: .touchUpInside)
    }
    
    private func configureSignInButton() {
        signInButton.configuration?.cornerStyle = .capsule
        signInButton.anchor(top: forgotPasswordButton.bottomAnchor,
                            leading: leadingAnchor,
                            trailing: trailingAnchor,
                            padding: .init(top: 20, left: 20, bottom: 0, right: 20),
                            size: .init(width: 0, height: 50))
        signInButton.addTarget(self, action: #selector(signInTapped), for: .touchUpInside)
    }
    
    private func configureStackView() {
        stackView.addArrangedSubViewsExt(infoLabel, signUpButton)
        stackView.anchor(top: signInButton.bottomAnchor, padding: .init(top: 5))
        signUpButton.anchor(size: .init(widthSize: 90))
        stackView.centerXInSuperView()
        signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
    }
    
    //MARK: - Tap Actions
    // Sign In Tap Action
    @objc private func signInTapped() {
        delegate?.signInTapped()
    }
    
    // Sign Up Tap Action
    @objc private func signUpTapped() {
        delegate?.signUpTapped()
    }
    
    // Forgot Password Tap Action
    @objc private func forgotPasswordTapped() {
        delegate?.forgotPasswordTapped()
    }
}
