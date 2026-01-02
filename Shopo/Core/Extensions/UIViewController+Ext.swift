//
//  UIViewController+Ext.swift
//  Shopo
//
//  Created by Aritra on 18/11/24.
//

import UIKit.UIViewController

extension UIViewController {
    //MARK: - Custom Alert
    func presentAlert(alertType: CustomAlertProtocol) {
        let alertVC = CustomAlertVC(alertType: alertType)
        alertVC.modalPresentationStyle = .overFullScreen
        alertVC.modalTransitionStyle = .crossDissolve
        self.present(alertVC, animated: true)
    }
    
    
    // Presents a default error alert with a standard message.
    func presentDefaultErrorAlert() {
        let alertVC = CustomAlertVC(alertTitle: "Something Went Wrong !",
                                    message: "We were unable to complete your task at this time . Please try again.",
                                    buttonTitle: "Ok")
        alertVC.modalPresentationStyle = .overFullScreen
        alertVC.modalTransitionStyle = .crossDissolve
        self.present(alertVC, animated: true)
    }
}
