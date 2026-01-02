//
//  CustomCollectionView.swift
//  Shopo
//
//  Created by Aritra on 21/11/24.
//

import UIKit

class CustomCollectionView: UICollectionView {
  //MARK: - Initialization
    override init(frame: CGRect,
                  collectionViewLayout layout: UICollectionViewLayout) {
        super.init(frame: frame, collectionViewLayout: layout)
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Convenience Initializer
    convenience init(backgroundColor: UIColor? = nil,
                     cornerRadius: CGFloat = .zero,
                     showScrollIndicator: Bool = true,
                     paging: Bool = false,
                     layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout(),
                     scrollDirection: UICollectionView.ScrollDirection? = nil) {
        self.init(frame: .zero, collectionViewLayout: layout)
        setUpLayout(layout)
        set(backgroundColor: backgroundColor,
            cornerRadius: cornerRadius,
            showScrollIndicator: showScrollIndicator,
            paging: paging)
        if let scrollDirection = scrollDirection {
            layout.scrollDirection = scrollDirection
        }
        layout.minimumLineSpacing = .zero
    }
    
    private func setUpLayout(_ layout: UICollectionViewFlowLayout) {
        // Additional layout configuration if needed
    }
    
    private func set(backgroundColor: UIColor? = nil,
                     cornerRadius: CGFloat = .zero,
                     showScrollIndicator: Bool = false,
                     paging: Bool = false) {
        self.backgroundColor = backgroundColor
        layer.cornerRadius = cornerRadius
        showsVerticalScrollIndicator = showScrollIndicator
        showsHorizontalScrollIndicator = showScrollIndicator
        isPagingEnabled = paging
    }
}
 
