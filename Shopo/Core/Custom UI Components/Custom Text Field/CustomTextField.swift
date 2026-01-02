//
//  CustomTextField.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

final class CustomTextField: UITextField {
    
    enum CustomTextFieldType {
        case username
        case password
        case email
    }
    
    private lazy var rightButton: UIButton = .init(configuration: .plain())
    private let authField: CustomTextFieldType
    
    init(fieldType: CustomTextFieldType) {
        self.authField = fieldType
        super.init(frame: .zero)
        
        translatesAutoresizingMaskIntoConstraints = false
        
        self.backgroundColor = .secondarySystemBackground
        self.layer.cornerRadius   = 10
        layer.borderWidth = 2
        layer.borderColor = UIColor.systemGray4.cgColor
        textColor  = .label
        tintColor = .label
        textAlignment  = .left
        adjustsFontSizeToFitWidth = true
        minimumFontSize = 12
        
        self.leftViewMode = .always
        self.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: self.frame.size.height))
        
        self.returnKeyType = .done
        self.autocorrectionType = .no
        self.autocapitalizationType = .none
        self.setTextFieldByAuthField()
       
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setTextFieldByAuthField() {
        switch authField {
        case .username:
            self.placeholder = "Username"
        case .password:
            self.placeholder = "Password"
            self.textContentType = .password
            self.isSecureTextEntry = true
            rightButton.setImage(UIImage(systemName: "eye.slash.fill"), for: .normal)
            rightButton.addTarget(self, action: #selector(toggleShowHide), for: .touchUpInside)
            rightButton.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
            rightViewMode = .always
            rightView = rightButton
        case .email:
            self.placeholder = "Email address"
            self.textContentType = .emailAddress
        }
    }
    
    //MARK: - Helper Tap Methods
    @objc private func toggleShowHide(button: UIButton) {
        self.isSecureTextEntry = !isSecureTextEntry
        rightButton.setImage(UIImage(systemName: isSecureTextEntry ? "eye.slash.fill" : "eye.fill"), for: .normal)
    }
}

