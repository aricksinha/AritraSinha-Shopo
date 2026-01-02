//
//  CustomAlertVC.swift
//  Shopo
//
//  Created by Aritra on 18/11/24.
//

import UIKit

class CustomAlertVC: UIViewController {
    //MARK: - Properties
    private var alertTitle: String?
    private var message: String?
    private var buttonTitle: String?
    
    //MARK: - UI Elements
    lazy var containerView = AlertContainerView()
    lazy var titleLabel = TitleLabel(fontSize: 20, textAlignment: .center, lineBreakMode: .byTruncatingTail)
    lazy var messageLabel = SecondaryCustomLabel(fontSize: 16, textAlignment: .center, lineBreakMode: .byWordWrapping)
    lazy var actionButton = CustomButton(bgColor: .systemPink, color: .systemPink, title: "Ok", systemImageName: "checkmark.circle")
    
    //MARK: - Initializer
    init(alertType: CustomAlertProtocol) {
        super.init(nibName: nil, bundle: nil)
        self.alertTitle = alertType.title
        self.message = alertType.message
        self.buttonTitle = alertType.buttonTitle
    }
    
    init(alertTitle: String, message: String, buttonTitle: String) {
        super.init(nibName: nil, bundle: nil)
        self.alertTitle = alertTitle
        self.message = message
        self.buttonTitle = buttonTitle
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }
   
    private func configureUI() {
        // placing background color transparent black
        view.backgroundColor = UIColor.black.withAlphaComponent(0.75)
        view.addSubviewsExtension(containerView,titleLabel,messageLabel,actionButton)
        configureLabels()
        configureButton()
        configureContainerView()
    }
    
    private func configureContainerView() {
        containerView.centerInSuperView()
        containerView.anchor(size: .init(width: 320, height: 200))
    }
    
    private func configureLabels() {
        titleLabel.text = alertTitle ?? "Something went wrong"
        titleLabel.anchor(top: containerView.topAnchor,
                          leading: containerView.leadingAnchor,
                          trailing: containerView.trailingAnchor,
                          padding: .init(top: 20, left: 20, bottom: 0, right: 20))
        messageLabel.text = message ?? "Unable to complete request"
        messageLabel.numberOfLines  = 4
        messageLabel.anchor(top: titleLabel.bottomAnchor,
                            leading: containerView.leadingAnchor,
                            bottom: actionButton.topAnchor,
                            trailing: containerView.trailingAnchor,
                            padding: .init(top: 20, left: 20, bottom: 40, right: 20))
    }
    
    private func configureButton() {
        actionButton.setTitle(buttonTitle ?? "Ok", for: .normal)
        actionButton.addTarget(self, action: #selector(dismissVC), for: .touchUpInside)
        actionButton.anchor(leading: containerView.leadingAnchor,
                            bottom: containerView.bottomAnchor,
                            trailing: containerView.trailingAnchor,
                            padding: .init(top: 0, left: 16, bottom: 20, right: 16),
                            size: .init(width: 0, height: 44))
    }
    
    @objc private func dismissVC() {
        dismiss(animated: true)
    }
}
