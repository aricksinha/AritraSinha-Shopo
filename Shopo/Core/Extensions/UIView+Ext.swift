//
//  UIView+Ext.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

extension UIView {
    //MARK: -  Adding SubView
    /// The addSubviews function uses variadic parameters (_ views: UIView...), allowing you to pass in multiple UIView instances separated by commas.
    func addSubviewsExtension(_ views: UIView...) {
        for view in views {
            addSubview(view)
        }
    }
    
    //MARK: - Auto Layout Constraints
    @discardableResult
    func anchor(top: NSLayoutYAxisAnchor? = nil,
                leading: NSLayoutXAxisAnchor? = nil,
                bottom: NSLayoutYAxisAnchor? = nil,
                trailing: NSLayoutXAxisAnchor? = nil,
                padding: UIEdgeInsets = .zero, size: CGSize = .zero) -> AnchoredConstraints  {
        // Set translatesAutoresizingMaskIntoConstraints to false for auto layout
        translatesAutoresizingMaskIntoConstraints = false
        
        var anchoredConstraints = AnchoredConstraints()
        
        //MARK: - Top Anchor
        if let top = top { anchoredConstraints.top = topAnchor.constraint(equalTo: top, constant: padding.top)}
        
        //MARK: - Leading Anchor
        if let leading = leading {
            anchoredConstraints.leading = leadingAnchor.constraint(equalTo: leading, constant: padding.left)
        }
        
        //MARK: - Bottom Anchor
        if let bottom = bottom { anchoredConstraints.bottom = bottomAnchor.constraint(equalTo: bottom, constant: -padding.bottom) }
        
        //MARK: - Trailing Anchor
        if let trailing = trailing {
            anchoredConstraints.trailing = trailingAnchor.constraint(equalTo: trailing, constant: -padding.right)
        }
        
        
        //MARK: - Width Anchor
        if size.width != 0 { anchoredConstraints.width = widthAnchor.constraint(equalToConstant: size.width) }
        
        //MARK: - Height Anchor
        if size.height != 0 { anchoredConstraints.height = heightAnchor.constraint(equalToConstant: size.height) }
        
        // Activate constraints
        [anchoredConstraints.top, anchoredConstraints.leading, anchoredConstraints.bottom, anchoredConstraints.trailing, anchoredConstraints.width, anchoredConstraints.height].forEach {
            $0?.isActive = true
        }
        
        return  anchoredConstraints
    }
    
    func fillSuperView(padding: UIEdgeInsets = .zero) {
        // Set translatesAutoresizingMaskIntoConstraints to false for auto layout
        translatesAutoresizingMaskIntoConstraints = false
        
        //MARK: - Top Anchor
        if let superViewTopAnchor = superview?.topAnchor {
            topAnchor.constraint(equalTo: superViewTopAnchor, constant: padding.top).isActive = true
        }
        
        //MARK: - Leading Anchor
        if let superViewLeadingAnchor = superview?.leadingAnchor {
            leadingAnchor.constraint(equalTo: superViewLeadingAnchor, constant: padding.left).isActive = true
        }
        
        //MARK: - Bottom Anchor
        if let superviewBottomAnchor = superview?.bottomAnchor {
            bottomAnchor.constraint(equalTo: superviewBottomAnchor, constant: -padding.bottom).isActive = true
        }
        
        //MARK: - Trailing Anchor
        if let superviewTrailingAnchor = superview?.trailingAnchor {
            trailingAnchor.constraint(equalTo: superviewTrailingAnchor, constant: -padding.right).isActive = true
        }
        
    }
    
    func centerInSuperView(size: CGSize = .zero) {
        // Set translatesAutoresizingMaskIntoConstraints to false for auto layout
        translatesAutoresizingMaskIntoConstraints = false
        
        //MARK: - Center X Anchor
        if let superViewCenterXAnchor = superview?.centerXAnchor {
            centerXAnchor.constraint(equalTo: superViewCenterXAnchor).isActive = true
        }
        
        //MARK: - Center Y Anchor
        if let superViewCenterYAnchor = superview?.centerYAnchor {
            centerYAnchor.constraint(equalTo: superViewCenterYAnchor).isActive = true
        }
        
        // MARK: - Width Anchor
        if size.width != 0 {
            widthAnchor.constraint(equalToConstant: size.width).isActive = true
        }
        
        // MARK: - Height Anchor
        if size.height != 0 {
            heightAnchor.constraint(equalToConstant: size.height).isActive = true
        }
    }
    
    // MARK: - Center in Superview
    func centerXInSuperView() {
        // Set translatesAutoresizingMaskIntoConstraints to false for auto layout
        translatesAutoresizingMaskIntoConstraints = false
        
        //MARK: - Center X Anchor
        if let superViewCenterXAnchor = superview?.centerXAnchor {
            centerXAnchor.constraint(equalTo: superViewCenterXAnchor).isActive = true
        }
    }
    
    func centerYInSuperView() {
        // Set translatesAutoresizingMaskIntoConstraints to false for auto layout
        translatesAutoresizingMaskIntoConstraints = false
        
        //MARK: - Center X Anchor
        if let superViewCenterYAnchor = superview?.centerYAnchor {
            centerYAnchor.constraint(equalTo: superViewCenterYAnchor).isActive = true
        }
        
        func constrainWidth(constant: CGFloat) {
            // Set translatesAutoresizingMaskIntoConstraints to false for auto layout
            translatesAutoresizingMaskIntoConstraints = false
            
            // MARK: - Width Anchor
            widthAnchor.constraint(equalToConstant: constant).isActive = true
        }
        
        func constrainHeight(constant: CGFloat) {
            // Set translates to false for auto layout
            translatesAutoresizingMaskIntoConstraints = false
            
            // MARK: - Height Anchor
            heightAnchor.constraint(equalToConstant: constant).isActive = true
        }
    }
    
    /// A structure that holds Auto Layout constraints for anchoring views.
    struct AnchoredConstraints {
        var top, leading, bottom, trailing, width, height: NSLayoutConstraint?
    }
}

extension UIEdgeInsets {
    init(top: CGFloat = .zero, leading: CGFloat = .zero, bottom: CGFloat = .zero, trailing: CGFloat = .zero) {
        self.init(top: top, left: leading, bottom: bottom, right: trailing)
    }
    
    init(horizontalPadding: CGFloat = .zero) {
        self.init(leading: horizontalPadding, trailing: horizontalPadding)
    }
    
    init(verticalPadding: CGFloat = .zero) {
        self.init(top: verticalPadding, bottom: verticalPadding)
    }
    
    init(all: CGFloat = .zero) {
        self.init(top: all, left: all, bottom: all, right: all)
    }
    
    init(horizontal: CGFloat, vertical: CGFloat) {
        self.init(top: vertical, left: horizontal, bottom: vertical, right: horizontal)
    }
}

extension CGSize {
    init(widthSize: CGFloat = .zero, heightSize: CGFloat = .zero) {
        self.init(width: widthSize, height: heightSize)
    }
}
