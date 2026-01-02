//
//  CustomImage.swift
//  Shopo
//
//  Created by Aritra on 21/11/24.
//

import UIKit

final class CustomImage: UIImageView {
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Convenience Initializer
    convenience init(image: UIImage? = nil,
                     contentMode: ContentMode = .scaleAspectFit,
                     cornerRadius: CGFloat = .zero) {
        self.init(frame: .zero)
        self.image = image
        self.contentMode = contentMode
        self.layer.cornerRadius = cornerRadius
        layer.masksToBounds = cornerRadius > 0
    }
}
