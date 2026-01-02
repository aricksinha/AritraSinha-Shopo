//
//  UIStackView+Ext.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit.UIStackView

extension UIStackView {
    func addArrangedSubViewsExt(_ views: UIView...) {
        for view in views {
            addArrangedSubview(view)
        }
    }
}
