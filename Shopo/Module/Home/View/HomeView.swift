//
//  HomeView.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

protocol HomeViewProtocol: AnyObject {
    func seeAllOfSpecialProduct()
    func goToFavouratePage()
}

class HomeView: UIView {

    //MARK: - Properties
    weak var delegate: HomeViewProtocol?
    
    //MARK: - UI Elements
    lazy var favoriteButton = CustomButton(bgColor: .productCollectionFavoriteButtonBG,
                                           color: .red,
                                           systemImageName: "suit.heart.fill",
                                           pointSize: 14,
                                           cornerStyle: .capsule)
    private let specialProductTitle = TitleLabel(fontSize: 22, textAlignment: .left, lineBreakMode: .byTruncatingTail)
    private let seeAllButton = CustomButton(bgColor: .clear, color: .label)
    private lazy var specialProductHStack = CustomStackView(axis: .horizontal, distribution: .fill)
    lazy var specialProductCollection = CustomCollectionView(backgroundColor: .white,
                                                             cornerRadius: 30,
                                                             showScrollIndicator: false,
                                                             paging: true,
                                                             scrollDirection: .horizontal)
    lazy var pageControl: UIPageControl = {
        let pageControl = UIPageControl()
        pageControl.numberOfPages = .zero
        pageControl.currentPage = .zero
        pageControl.pageIndicatorTintColor = .gray
        pageControl.currentPageIndicatorTintColor = .brown
        return pageControl
    }()
    
    private let categoryTitle = TitleLabel(fontSize: 22, textAlignment: .left, lineBreakMode: .byTruncatingTail)
    lazy var categoryCollection = CustomCollectionView(showScrollIndicator: false,
                                                       scrollDirection: .horizontal)
    
    lazy var productCollection = CustomCollectionView(showScrollIndicator: false, scrollDirection: .vertical)
    
    
    //MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
   
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureUI() {
        backgroundColor = .secondarySystemBackground
        addSubviewsExtension(specialProductHStack, specialProductCollection, pageControl, categoryTitle, categoryCollection, productCollection)
        
        configureSpecialProductTitleHStack()
        configureSpecialProductCollection()
        configurePageControl()
        configureCategoryTitle()
        configureCategoryCollection()
        configureProductCollection()
    }
    
    private func configureSpecialProductTitleHStack() {
        specialProductHStack.addArrangedSubViewsExt(specialProductTitle, UIView(),seeAllButton)
        seeAllButton.setTitle("See All", for: .normal)
        specialProductTitle.text = "Special Products"
        specialProductHStack.anchor(top: safeAreaLayoutGuide.topAnchor,
                                    leading: leadingAnchor,
                                    trailing: trailingAnchor,
                                    padding: .init(leading: 10, trailing: 10))
        seeAllButton.addTarget(self, action: #selector(seeAllTapAction), for: .touchUpInside)
    }
    
    private func configureSpecialProductCollection() {
        specialProductCollection.accessibilityIdentifier = "specialProductsCollection"
        specialProductCollection.anchor(top: specialProductTitle.bottomAnchor,
                                        leading: leadingAnchor,
                                        trailing: trailingAnchor,
                                        padding: .init(top: 20, leading: 10, trailing: 10))
        specialProductCollection.heightAnchor.constraint(equalToConstant: 150).isActive = true
    }
    
    private func configurePageControl() {
        pageControl.anchor(top: specialProductCollection.bottomAnchor,
                           leading: leadingAnchor,
                           trailing: trailingAnchor)
        pageControl.heightAnchor.constraint(equalToConstant: 20).isActive = true
        pageControl.addTarget(self, action: #selector(pageControlValueChanged), for: .valueChanged)
    }
    
    private func configureCategoryTitle() {
        categoryTitle.text = "Categories"
        categoryTitle.anchor(top: pageControl.bottomAnchor,
                             leading: leadingAnchor,
                             trailing: trailingAnchor,
                             padding: .init(top: 10, leading: 10))
    }
    
    private func configureCategoryCollection() {
        categoryCollection.accessibilityIdentifier = "categoryCollection"
        categoryCollection.anchor(top: categoryTitle.bottomAnchor,
                                  leading: leadingAnchor,
                                  trailing: trailingAnchor,
                                  padding: .init(top: 10),
                                  size: .init(heightSize: 90))
    }
    
    private func configureProductCollection() {
        productCollection.accessibilityIdentifier = "productCollection"
        productCollection.anchor(top: categoryCollection.bottomAnchor,
                                 leading: leadingAnchor,
                                 bottom: safeAreaLayoutGuide.bottomAnchor,
                                 trailing: trailingAnchor,
                                 padding: .init(top: 10, leading: 10, trailing: 10))
    }
    
    //MARK: - Actions
    @objc private func pageControlValueChanged() {
        let selectedPage = pageControl.currentPage
        let indexPath = IndexPath(item: selectedPage, section: 0)
        specialProductCollection.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
    }
    
    @objc private func seeAllTapAction() {
        delegate?.seeAllOfSpecialProduct()
    }
}
