//
//  ForgotPasswordView.swift
//  Shopo
//
//  Created by Aritra on 17/11/24.
//

import UIKit

protocol ForgotPasswordProtocol: AnyObject {
   func didTapSubmitButton()
   func didTapSignInButton()
}

class ForgotPasswordView: UIView {
    //MARK: - Properties
    private var headLabel = TitleLabel(text: "Forgot Password",fontSize: 20)
    lazy var emailTextField = CustomTextField(fieldType: .email)
    lazy var submitButton = CustomButton(bgColor: .productCollectionFavoriteButtonBG,
                                         color: .productCollectionFavoriteButtonBG,
                                         title: "Submit",
                                         fontSize: 22,
                                         cornerStyle: .capsule)
    private let infoLabel = TitleLabel(text: "Already have an account?",
                                       fontSize: 16,
                                       fontWeight: .regular,
                                       numberOflines: 1)
    lazy var signInButton = CustomButton(bgColor: .clear,
                                         color: .label,
                                         title: "Sign In",
                                         fontSize: 16,
                                         fontWeight: .bold)
    lazy var stackView = CustomStackView(axis: .horizontal, alignment: .center)
   
    weak var delegate: ForgotPasswordProtocol?
    
    //MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureUI() {
        addSubviewsExtension(headLabel, emailTextField, submitButton, stackView)
        configureHeadLabel()
        configureTextFields()
        configureSubmitButton()
        configureStackView()
    }
    
    private func configureHeadLabel() {
        headLabel.anchor(top: topAnchor,
                         leading: leadingAnchor,
                         trailing: trailingAnchor,
                         padding: .init(top: 80, leading: 20, trailing: 20))
    }

    private func configureTextFields() {
        emailTextField.anchor(top: headLabel.bottomAnchor,
                              leading: leadingAnchor,
                              trailing: trailingAnchor,
                              padding: .init(top: 20, leading: 20, trailing: 20),
                              size: .init(width: 0, height: 50))
    }
    
    private func configureSubmitButton() {
        submitButton.anchor(top: emailTextField.bottomAnchor,
                            leading: leadingAnchor,
                            trailing: trailingAnchor,
                            padding: .init(top: 20, leading: 20, trailing: 20), size: .init(width: 0, height: 50))
        submitButton.addTarget(self, action: #selector(submitButtonTapped), for: .touchUpInside)
    }
    
    private func configureStackView() {
        stackView.addArrangedSubViewsExt(infoLabel, signInButton)
        stackView.anchor(top: submitButton.bottomAnchor,
                         padding: .init(top: 5))
        signInButton.anchor(size: .init(widthSize: 90))
        stackView.centerXInSuperView()
        signInButton.addTarget(self, action: #selector(signInTapped), for: .touchUpInside)
    }
    
    @objc private func submitButtonTapped() {
        delegate?.didTapSubmitButton()
    }
    
    @objc private func signInTapped() {
        delegate?.didTapSignInButton()
    }
}
