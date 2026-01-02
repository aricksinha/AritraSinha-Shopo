//
//  HomeVC.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

protocol HomeVCInterface: AnyObject {
    func pushDetailVC(product: Product)
    func configureViewController()
    func specialProductReloadData()
    func categoryCollectionReloadData()
}

class HomeVC: UIViewController {
    
    //MARK: - Properties
    private let homeView = HomeView()
    private lazy var viewModel: HomeViewModel = HomeViewModel(viewController: self)
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel.viewWillAppear()
    }
    
    override func loadView() {
        view = homeView
    }
    
    //MARK: - Configure ViewController
    private func configureNavigationController() {
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "Home", style: .plain, target: nil, action: nil)
        navigationController?.navigationBar.topItem?.title = ""
        navigationItem.backBarButtonItem?.tintColor = .label
        let titleLabel = UILabel()
        titleLabel.text = "Shopo🛒"
        titleLabel.font = UIFont.systemFont(ofSize: 22)
        self.navigationItem.titleView = titleLabel
        
        let rightBarButton = UIBarButtonItem(customView: homeView.favoriteButton)
        navigationItem.rightBarButtonItem = rightBarButton
    }
    
    //MARK: - Register Custom Cell
    private func collectionCellRegister() {
        homeView.specialProductCollection.register(SpecialProductCell.self,
                                                   forCellWithReuseIdentifier: SpecialProductCell.identifier)
        homeView.categoryCollection.register(CatergoryCollectionCell.self,
                                             forCellWithReuseIdentifier: CatergoryCollectionCell.identifier)
        homeView.productCollection.register(ProductCollectionCell.self,
                                            forCellWithReuseIdentifier: ProductCollectionCell.identifier)
    }
    
    //MARK: - Setup Delegates
    private func setUpDelegates() {
        homeView.specialProductCollection.dataSource = self
        homeView.specialProductCollection.delegate = self
        
        homeView.categoryCollection.dataSource = self
        homeView.categoryCollection.delegate = self
        
        homeView.productCollection.dataSource = self
        homeView.productCollection.delegate = self
    }
}

//MARK: - Collection View Delegate / Datasource Extension
extension HomeVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        switch collectionView {
        case homeView.specialProductCollection:  return viewModel.specialProductsAll.count
        case homeView.categoryCollection: return viewModel.categories.count
        case homeView.productCollection: return viewModel.productByCategory.count
        default: return 0
        }
       
    }
    
    // MARK: - UICollectionView -> cellForItemAt
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        switch collectionView {
        case homeView.specialProductCollection:
            guard let cell = homeView.specialProductCollection.dequeueReusableCell(withReuseIdentifier: SpecialProductCell.identifier,for: indexPath) as? SpecialProductCell else {
                return UICollectionViewCell()
            }
            let data = viewModel.specialProductsAll[indexPath.item]
            cell.setData(with: data)
            return cell
        case homeView.categoryCollection:
            guard let cell = homeView.categoryCollection.dequeueReusableCell(withReuseIdentifier: CatergoryCollectionCell.identifier,
                                                                             for: indexPath) as? CatergoryCollectionCell else {
                return UICollectionViewCell()
            }
            let category = viewModel.categories[indexPath.item]
            cell.setData(with: category)
            return cell
        case homeView.productCollection:
            guard let cell = homeView.productCollection.dequeueReusableCell(withReuseIdentifier: ProductCollectionCell.identifier, for: indexPath) as? ProductCollectionCell else {
                return UICollectionViewCell()
            }
            let products = viewModel.productByCategory[indexPath.item]
            cell.configure(with: products)
            return cell
        default: return UICollectionViewCell()
        }
        
    }
    
    // MARK: - UICollectionViewLayout -> sizeForItemAt
    // determine cell size
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        switch collectionView {
        case homeView.specialProductCollection:
            return CGSize(width: homeView.specialProductCollection.frame.width,
                          height: homeView.specialProductCollection.frame.height)
        case homeView.categoryCollection:
            return CGSize(width: homeView.categoryCollection.frame.height,
                          height: homeView.categoryCollection.frame.height)
        case homeView.productCollection:
            return CGSize(width: homeView.productCollection.frame.width / 2  - 10,
                          height: homeView.productCollection.frame.width / 2  - 15)
        default:
            return CGSize(width: 20, height: 20)
        }
    }
    
    // MARK: - UICollectionView -> didSelectItemAt
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        switch collectionView {
        case homeView.specialProductCollection, homeView.productCollection:
            return viewModel.specialProductDidSelectItem(at: indexPath)
        case homeView.categoryCollection:
            return viewModel.categoryDidSelectItem(at: indexPath)
        default: return
        }
    }
}

//MARK: - HomeViewInterface
extension HomeVC: HomeVCInterface {
    func pushDetailVC(product: Product) {
        let productDetailVC = ProductDetailVC(product: product)
        productDetailVC.navigationItem.title = nil
        productDetailVC.navigationItem.backButtonTitle = "Home" // Set the custom back button text
        navigationController?.pushViewController(productDetailVC, animated: true)
    }
    
    func configureViewController() {
        self.configureNavigationController()
        homeView.delegate = self
        collectionCellRegister()
        setUpDelegates()
    }
    
    func specialProductReloadData() {
        homeView.specialProductCollection.reloadData()
        homeView.pageControl.numberOfPages = viewModel.specialProductsAll.count
    }
    
    func categoryCollectionReloadData() {
        homeView.categoryCollection.reloadData()
        homeView.productCollection.reloadData()
    }
}

//MARK: - ScrollViewDelegate
extension HomeVC: UIScrollViewDelegate {
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        switch scrollView {
        case homeView.specialProductCollection:
            let currentPage = Int(scrollView.contentOffset.x / scrollView.frame.size.width)
            homeView.pageControl.currentPage = currentPage
        default:
            return
        }
    }
}

extension HomeVC: HomeViewProtocol {
    func seeAllOfSpecialProduct() {
        
    }
    
    func goToFavouratePage() {
        
    }
}
