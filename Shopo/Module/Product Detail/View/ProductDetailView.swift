//
//  ProductDetailView.swift
//  Shopo
//
//  Created by Aritra on 23/11/24.
//

import UIKit

protocol ProductDetailViewProtocol: AnyObject {
    func addToFavourite()
    func addProductToCart()
}

class ProductDetailView: UIView {
   //MARK: - Properties
    weak var delegate: ProductDetailViewProtocol?
    
    //MARK: - UI Elements
    lazy var productImage = CustomImage(image: UIImage(named: "tekTas"))
    lazy var productTitle = TitleLabel(text: "Loren Ipsum monten text",
                                       fontSize: 20,
                                       textAlignment: .left,
                                       lineBreakMode: .byTruncatingTail,
                                       numberOflines: 1)
    lazy var addToFavouriteButton = CustomButton(bgColor: .productInfo,
                                                 color: .productInfo,
                                                 systemImageName: "suit.heart",
                                                 pointSize: 20,
                                                 cornerStyle: .capsule)
    private lazy var favAndTitleHStack = CustomStackView(axis: .horizontal, distribution: .fill)
    private lazy var seperatorView = CustomView(backgroundColor: .tertiaryLabel)
    private lazy var salesAndRatingHStack = CustomStackView(axis: .horizontal,spacing: 20)
    private lazy var salesAmountView = CustomView(backgroundColor: .systemGray6, cornerRadius: 14)
    lazy var salesAmountLabel = TitleLabel(text: "320 sold", fontSize: 15, textAlignment: .center)
    private lazy var ratingHStack = CustomStackView(axis: .horizontal, alignment: .center, spacing: 8)
    private lazy var ratingImage = CustomImage(image: UIImage(systemName: "star.leadinghalf.filled"))
    lazy var ratingLabel = TitleLabel(text: "4.5",fontSize: 16, textAlignment: .left)
    private lazy var priceTitleAndButtonHStack = CustomStackView(axis: .horizontal, distribution: .equalCentering)
    private lazy var priceVStack = CustomStackView(axis: .vertical, alignment: .center, spacing: 6)
    lazy var priceTitle = TitleLabel(text: "Price", fontSize: 16, textAlignment: .center, fontWeight: .semibold)
    lazy var priceLabel = TitleLabel(text: "£18.65", fontSize: 22, textAlignment: .center)
    private lazy var addToCartButton = CustomButton(bgColor: .productInfo,
                                                    color: .productInfo,
                                                    title: "Add To Cart",
                                                    systemImageName: "handbag",
                                                    cornerStyle: .capsule)
    
    private lazy var descriptionTextView: UITextView = {
        let textView = UITextView()
        textView.isScrollEnabled = true
        textView.font = UIFont.systemFont(ofSize: 18)
        textView.textAlignment = .justified
        textView.backgroundColor = .systemBackground
        textView.isEditable = false
        textView.isSelectable = false
        return textView
    }()
    private lazy var seperatorView2 = CustomView(backgroundColor: .tertiaryLabel)
    
    //MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - UI Configuration
    func configureUI() {
        addSubviewsExtension(productImage, favAndTitleHStack, seperatorView, salesAndRatingHStack, descriptionTextView, seperatorView2, priceTitleAndButtonHStack)
        configureProductImage()
        configureFavAndTitleHStack()
        configureSeperator()
        configureSalesAndRatingHStack()
        configureDescLabel()
        configureSeperatorView2()
        configurePriceAndButtonHStack()
    }
    
    func configureProductImage() {
        productImage.backgroundColor = .white
        productImage.anchor(top: safeAreaLayoutGuide.topAnchor,
                            leading: leadingAnchor,
                            trailing: trailingAnchor,
                            size: .init(heightSize: 230))
    }
    
    func configureFavAndTitleHStack() {
        productTitle.accessibilityIdentifier = "productTitle"
        favAndTitleHStack.addArrangedSubViewsExt(productTitle, addToFavouriteButton)
        addToFavouriteButton.widthAnchor.constraint(equalTo: addToFavouriteButton.heightAnchor).isActive = true
        favAndTitleHStack.anchor(top: productImage.bottomAnchor,
                                 leading: leadingAnchor,
                                 trailing: trailingAnchor,
                                 padding: .init(horizontalPadding: 10))
    }
    
    func configureDescriptionTextView() {
        descriptionTextView.text = "Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry.."
    }
    
    func configureSeperator() {
        seperatorView.anchor(top: favAndTitleHStack.bottomAnchor,
                             leading: leadingAnchor,
                             trailing: trailingAnchor,
                             padding: .init(all: 10),
                             size: .init(heightSize: 1.1))
    }
    
    func configureSalesAndRatingHStack() {
        salesAndRatingHStack.addArrangedSubViewsExt(salesAmountView, ratingHStack, UIView())
        ratingHStack.addArrangedSubViewsExt(ratingImage, ratingLabel)
        salesAmountView.addSubview(salesAmountLabel)
        
        salesAmountView.anchor(size: .init(width: 100, height: 40))
        salesAmountLabel.centerInSuperView()
        ratingImage.tintColor = .label
        salesAndRatingHStack.anchor(top: seperatorView.bottomAnchor,
                                    leading: leadingAnchor,
                                    trailing: trailingAnchor,
                                    padding: .init(top: 10, leading: 10),
                                    size: .init(widthSize: 180))
    }
    
    func configureDescLabel() {
        descriptionTextView.anchor(top: salesAndRatingHStack.bottomAnchor,
                                   leading: leadingAnchor,
                                   bottom: seperatorView2.topAnchor,
                                   trailing: trailingAnchor,
                                   padding: .init(all: 12))
    }
    
    func configureSeperatorView2() {
        seperatorView2.anchor(top: descriptionTextView.bottomAnchor,
                              leading: leadingAnchor,
                              bottom: priceTitleAndButtonHStack.topAnchor,
                              trailing: trailingAnchor,
                              padding: .init(all: 10),
                              size: .init(heightSize: 1.1))
    }
    
    func configurePriceAndButtonHStack() {
        priceTitleAndButtonHStack.addArrangedSubViewsExt(priceVStack, addToCartButton)
        priceVStack.addArrangedSubViewsExt(priceTitle, priceLabel)
        addToCartButton.anchor(size: .init(widthSize: 200))
        priceTitleAndButtonHStack.anchor(top: seperatorView2.bottomAnchor,
                                         leading: leadingAnchor,
                                         bottom: safeAreaLayoutGuide.bottomAnchor,
                                         trailing: trailingAnchor,
                                         padding: .init(leading: 10, bottom: 10, trailing: 10))
    }
    
    func setDataToUI(product: Product) {
        if let image = product.image {
            productImage.downloadSetImage(url: image)
        }
        productTitle.text = product.title
        if let rating = product.rating, let ratingCount = rating.count {
            salesAmountLabel.text = "\(String(describing: ratingCount)) Sold"
            ratingLabel.text = rating.rate?.description
        }
        descriptionTextView.text = product.description
        if let price = product.price {
            priceLabel.text = "£" + String(price)
        }
    }
}
