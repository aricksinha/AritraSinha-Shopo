//
//  SpecialProductCell.swift
//  Shopo
//
//  Created by Aritra on 21/11/24.
//

import UIKit

final class SpecialProductCell: UICollectionViewCell {
    //MARK: - Cell's Identifier
    static let identifier = "SpecialProductCell"
    
    //MARK: - UI Elements
    private lazy var productImage = CustomImage(image: UIImage(named: "tekTas")!,cornerRadius: 30)
    private lazy var productTitle = TitleLabel(fontSize: 15,
                                               textAlignment: .center,
                                               lineBreakMode: .byWordWrapping,
                                               textColor: .black)
    private lazy var productStack = CustomStackView(axis: .horizontal,
                                                    alignment: .center,
                                                    distribution: .fillEqually,
                                                    spacing: 18)
    
    //MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        layer.cornerRadius = 30
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureUI() {
        addSubviewsExtension(productStack)
        configureSpecialHStack()
    }
    
    private func configureSpecialHStack() {
        productStack.addArrangedSubViewsExt(productTitle, productImage)
        productStack.fillSuperView(padding: .init(top: 10, left: 10, bottom: 10, right: 10))
    }
    
    func setData(with data: Product) {
        self.productTitle.text = data.title
        if let imageURL = data.image {
            productImage.downloadSetImage(url: imageURL)
        }
    }
}
