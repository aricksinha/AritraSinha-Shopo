//
//  CustomStackView.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

class CustomStackView: UIStackView {
    //MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Convenience Initializer
    convenience init(axis: NSLayoutConstraint.Axis? = nil,
                     alignment: UIStackView.Alignment? = nil,
                     distribution: UIStackView.Distribution? = nil,
                     spacing: CGFloat? = nil,
                     bgColor: UIColor? = nil,
                     cornerRadius: CGFloat? = nil) {
        self.init(frame: .zero)
        set(axis: axis,
            alignment: alignment,
            distribution: distribution,
            spacing: spacing,
            bgColor: bgColor,
            cornerRadius: cornerRadius)
    }
    
    func configure() {
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func set(axis: NSLayoutConstraint.Axis? = nil,
                     alignment: UIStackView.Alignment? = nil,
                     distribution: UIStackView.Distribution? = nil,
                     spacing: CGFloat? = nil,
                     bgColor: UIColor? = nil,
                     cornerRadius: CGFloat? = nil) {
        if let axis = axis { self.axis = axis }
        if let alignment = alignment { self.alignment = alignment }
        if let distribution = distribution { self.distribution = distribution }
        if let spacing = spacing { self.spacing = spacing }
        if let bgColor = bgColor { self.backgroundColor = bgColor }
        if let cornerRadius = cornerRadius { self.layer.cornerRadius = cornerRadius }
    }
}
