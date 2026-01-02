//
//  ProductCollectionCell.swift
//  Shopo
//
//  Created by Aritra on 22/11/24.
//

import UIKit

class ProductCollectionCell: UICollectionViewCell {
    
    //MARK: - Cell's Identifier
    static let identifier = "ProductCollectionCell"
    
    //MARK: - UI Element
    private lazy var infoSeperatorView = CustomView(backgroundColor: .productInfo,
                                                    cornerRadius: 10)
    private lazy var imageContainerView = CustomView(backgroundColor: .white,
                                                     cornerRadius: 10)
    private lazy var productImageView = CustomImage(image: UIImage(named: "headset"))
    private lazy var productFavouriteButton = CustomButton(bgColor: .productInfo,
                                                           color: .productInfo,
                                                           systemImageName: "suit.heart",
                                                           pointSize: 14,
                                                           cornerStyle: .capsule)
    private lazy var productInfoHStackView = CustomStackView(axis: .horizontal,alignment: .center)
    private lazy var productInfoVStackView = CustomStackView(axis: .vertical, alignment: .leading)
    private lazy var productInfoLabel = TitleLabel(fontSize: 12,
                                                   textAlignment: .left,
                                                   fontWeight: .regular,
                                                   textColor: .black,
                                                   numberOflines: 1)
    private lazy var priceLabel = TitleLabel(fontSize: 14,
                                             textAlignment: .left,
                                             fontWeight: .bold,
                                             textColor: .black)
    private lazy var addToCartButton = CustomButton(bgColor: .clear, 
                                                    color: .productCollectionFavoriteButtonBG,
                                                    systemImageName: "cart")
    
    //MARK: - Properties
    private var product: Product?
    
    //MARK: - Initializer font
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureUI() {
        addSubviewsExtension(infoSeperatorView, imageContainerView)
        configureInfoSeperatorView()
        configureImageContainerView()
        configureFavouriteButton()
        configureProductImageView()
        configureProductInfoHStackView()
    }
    
    private func configureInfoSeperatorView() {
        infoSeperatorView.anchor(leading: leadingAnchor,
                                 bottom: bottomAnchor,
                                 trailing: trailingAnchor,
                                 size: .init(heightSize: 100))
    }
    
    private func configureImageContainerView() {
        imageContainerView.widthAnchor.constraint(equalTo: safeAreaLayoutGuide.widthAnchor, constant: -20).isActive = true
        imageContainerView.heightAnchor.constraint(equalToConstant: 120).isActive = true
        imageContainerView.centerXInSuperView()
        imageContainerView.centerYAnchor.constraint(equalTo: infoSeperatorView.topAnchor).isActive = true
    }
    
    private func configureProductImageView() {
        imageContainerView.addSubview(productImageView)
        productImageView.fillSuperView(padding: .init(top: 10, leading: 20, bottom: 10, trailing: 40))
    }
    
    private func configureFavouriteButton() {
        imageContainerView.addSubview(productFavouriteButton)
        productFavouriteButton.anchor(top: imageContainerView.topAnchor,
                                      trailing: imageContainerView.trailingAnchor,
                                      padding: .init(top: 4, trailing: 4),
                                      size: .init(width: 25, height: 25))
    }
    
    private func configureProductInfoHStackView() {
        infoSeperatorView.addSubview(productInfoHStackView)
        productInfoHStackView.addArrangedSubViewsExt(productInfoVStackView, addToCartButton)
        productInfoVStackView.addArrangedSubViewsExt(productInfoLabel, priceLabel)
        
        productInfoHStackView.anchor(top: imageContainerView.bottomAnchor,
                                     leading: imageContainerView.leadingAnchor,
                                     trailing:imageContainerView.trailingAnchor, padding: .init(top: 8))
    }
    
    //MARK: - CongifureCell
    func configure(with data: Product){
        self.product = data
        if let imageURL = data.image {
            productImageView.downloadSetImage(url: imageURL)
        }
        productInfoLabel.text = data.title
        
        if let productPrice = data.price {
            priceLabel.text = "£" + String(productPrice)
        }
    }
}
