//
//  TitleLabel.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

class TitleLabel: UILabel {

    //MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Convenience Initializer
    convenience init(text: String? = nil,
                     fontSize: CGFloat,
                     textAlignment: NSTextAlignment = .left,
                     fontWeight: FontWeight =  .bold,
                     lineBreakMode: NSLineBreakMode? = nil,
                     textColor: UIColor = .label,
                     numberOflines: Int = 0) {
        self.init(frame: .zero)
        self.text = text
        self.font = UIFont.systemFont(ofSize: fontSize, weight: fontWeight.fontWightToUIFontWeight())
        self.textAlignment = textAlignment
        self.lineBreakMode = lineBreakMode ?? .byTruncatingTail
        self.textColor = textColor
        self.numberOfLines = numberOflines
    }
}
