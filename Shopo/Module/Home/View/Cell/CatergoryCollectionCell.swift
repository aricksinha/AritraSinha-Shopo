//
//  CatergoryCollectionCell.swift
//  Shopo
//
//  Created by Aritra on 22/11/24.
//

import UIKit.UICollectionViewCell

final class CatergoryCollectionCell: UICollectionViewCell {
    //MARK: - Cell's Identifier
    static let identifier = "CategoryCollectionCell"
    
    //MARK: - UI Elements
    private lazy var categoryImage = CustomImage(cornerRadius: 30)
    private lazy var categoryTitle = TitleLabel(fontSize: 12,
                                                textAlignment: .center,
                                                fontWeight: .regular,
                                                lineBreakMode: .byWordWrapping)
    private lazy var categoryVStack = CustomStackView(axis: .vertical, alignment: .center, spacing: 8)
    
    //MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - UI Configuration
    private func configureUI() {
        addSubviewsExtension(categoryVStack)
        configureCategoryStack()
    }
    
    private func configureCategoryStack() {
        categoryVStack.addArrangedSubViewsExt(categoryImage, categoryTitle)
        categoryVStack.centerInSuperView()
        categoryImage.backgroundColor = .lightGray
        categoryVStack.anchor(size: .init(width: 80, height: 80))
        categoryImage.anchor(size: .init(width: 60, height: 60))
    }
    
    func setData(with category: Category) {
        self.categoryTitle.text = category.name
        self.categoryImage.image = category.image
    }
}
