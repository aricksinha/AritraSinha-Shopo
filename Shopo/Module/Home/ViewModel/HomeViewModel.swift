//
//  HomeViewModel.swift
//  Shopo
//
//  Created by Aritra on 21/11/24.
//

import  UIKit

final class HomeViewModel {
    //MARK: - Properties
    private weak var viewController: HomeVCInterface?
    private let networkManager: NetworkManagerProtocol
    
    var specialProductsAll : [Product] = []
    var allProducts: [Product] = []
    var productByCategory: [Product] = []
    var categories = Category.allCases
    private var selectedCategory = Category.all
    
    //MARK: - Initializer
    init(viewController: HomeVCInterface, networkManager: NetworkManagerProtocol = NetworkManager()) {
        self.viewController = viewController
        self.networkManager = networkManager
    }
    
    //MARK: - Functions
    private func fetchSpecialProducts() {
        self.networkManager.getProducts { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let products):
                self.specialProductsAll = products
                viewController?.specialProductReloadData()
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
    
    private func fetchProductByCategoryAll() {
        networkManager.getProducts { [weak self] products in
            guard let self = self else { return }
            switch products {
            case .success(let products):
                self.allProducts = products
                self.productByCategory = products
                viewController?.categoryCollectionReloadData()
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
    
    private func fetchProductByCategory(category: Category) {
        if category == .all {
            productByCategory = allProducts
            return
        }
        productByCategory = allProducts.filter{ $0.category == category }
        viewController?.categoryCollectionReloadData()
    }
}

extension HomeViewModel {
    func viewDidLoad() {
        viewController?.configureViewController()
        self.fetchSpecialProducts()
        self.fetchProductByCategoryAll()
    }
    
    func viewWillAppear() {
        fetchProductByCategoryAll()
    }
    
    func categoryDidSelectItem(at indexPath: IndexPath) {
        let category = categories[indexPath.item]
        fetchProductByCategory(category: category)
    }
    
    func specialProductDidSelectItem(at indexPath: IndexPath) {
        let product = specialProductsAll[indexPath.item]
        viewController?.pushDetailVC(product: product)
    }
}
