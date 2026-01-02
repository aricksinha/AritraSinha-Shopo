//
//  CustomView.swift
//  Shopo
//
//  Created by Aritra on 22/11/24.
//

import UIKit

class CustomView: UIView {

    //MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    convenience init(backgroundColor: UIColor? = nil,
                     clipToBound: Bool? = nil,
                     cornerRadius: CGFloat? = nil,
                     maskedCorner: CACornerMask? = nil) {
        self.init(frame: .zero)
        if let backgroundColor = backgroundColor {
            self.backgroundColor = backgroundColor
        }
        if let clipToBound = clipToBound {
            self.clipsToBounds = clipToBound
        }
        if let cornerRadius = cornerRadius {
            self.layer.cornerRadius = cornerRadius
        }
        if let maskedCorner = maskedCorner {
            layer.maskedCorners = maskedCorner
        }
    }
}
