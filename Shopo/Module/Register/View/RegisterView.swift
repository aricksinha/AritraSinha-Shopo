//
//  RegisterView.swift
//  Shopo
//
//  Created by Aritra on 17/11/24.
//

import UIKit

protocol RegisterViewProtocol: AnyObject {
    func signUpTapped()
    func signInTapped()
}

class RegisterView: UIView {
    //MARK: - Properties
    private let headLabel = TitleLabel(text: "Create an Account", fontSize: 20)
    lazy var userNameTextField = CustomTextField(fieldType: .username)
    lazy var emailTextField = CustomTextField(fieldType: .email)
    lazy var passwordTextField = CustomTextField(fieldType: .password)
    lazy var rePasswordTextField = CustomTextField(fieldType: .password)
    
    private lazy var signUpButton = CustomButton(bgColor: .productCollectionFavoriteButtonBG,
                                                 color: .productCollectionFavoriteButtonBG,
                                                 title: "Sign Up",
                                                 fontSize: 22,
                                                 cornerStyle: .capsule)
    private let infoLabel = TitleLabel(text: "Already have an account?",
                                       fontSize: 16,
                                       fontWeight: .regular,
                                       numberOflines: 1)
    private lazy var signInButton = CustomButton(bgColor: .clear,
                                                 color: .label,
                                                 title: "Sign In",
                                                 fontSize: 16,
                                                 fontWeight: .bold)
    private lazy var stackView = CustomStackView(axis: .horizontal, alignment: .center)
    
    weak var delegate: RegisterViewProtocol?
    
    //MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: UI Configuration
    private func configureUI() {
        addSubviewsExtension(headLabel,
                             userNameTextField,
                             emailTextField,
                             passwordTextField,
                             rePasswordTextField,
                             signUpButton, stackView)
        configureHeadLabel()
        configureTextFields()
        configureSignUpButton()
        configureStackView()
    }
    
    private func configureHeadLabel() {
        headLabel.anchor(top: topAnchor,
                         leading: leadingAnchor,
                         padding: .init(top: 80, left: 20, bottom: 0, right: 0))
    }
    
    private func configureTextFields() {
        userNameTextField.anchor(top: headLabel.bottomAnchor,
                                 leading: leadingAnchor,
                                 trailing: trailingAnchor,
                                 padding: .init(top: 40, left: 20, bottom: 0, right: 20),
                                 size: .init(width: 0, height: 50))
        emailTextField.anchor(top: userNameTextField.bottomAnchor,
                              leading: leadingAnchor,
                              trailing: trailingAnchor,
                              padding: .init(top: 20, leading: 20, trailing: 20),
                              size: .init(width: 0, height: 50))
        passwordTextField.anchor(top: emailTextField.bottomAnchor,
                                 leading: leadingAnchor,
                                 trailing: trailingAnchor,
                                 padding: .init(top: 20, leading: 20, trailing: 20),
                                 size: .init(width: 0, height: 50))
        rePasswordTextField.placeholder = "Repassword"
        rePasswordTextField.anchor(top: passwordTextField.bottomAnchor,
                                 leading: leadingAnchor,
                                 trailing: trailingAnchor,
                                 padding: .init(top: 20, leading: 20, trailing: 20),
                                 size: .init(width: 0, height: 50))
    }
    
    private func configureSignUpButton() {
        signUpButton.anchor(top: rePasswordTextField.bottomAnchor,
                            leading: leadingAnchor,
                            trailing: trailingAnchor,
                            padding: .init(top: 20, leading: 20, trailing: 20),
                            size: .init(heightSize: 50))
        signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
    }
    
    private func configureStackView() {
        stackView.addArrangedSubViewsExt(infoLabel, signInButton)
        
        stackView.anchor(top: signUpButton.bottomAnchor,
                         padding: .init(top: 5))
        signInButton.anchor(size: .init(widthSize: 90))
        stackView.centerXInSuperView()
        
        signInButton.addTarget(self, action: #selector(signInTapped), for: .touchUpInside)
    }
    
    //MARK: - Actions
    @objc private func signUpTapped() {
        delegate?.signUpTapped()
    }
    
    @objc private func signInTapped() {
        delegate?.signInTapped()
    }
}
