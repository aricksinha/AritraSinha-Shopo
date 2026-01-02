//
//  ProductDetailVC.swift
//  Shopo
//
//  Created by Aritra on 23/11/24.
//

import UIKit

class ProductDetailVC: UIViewController {
    //MARK: - Properties
    private let productDetailView = ProductDetailView()
    var product: Product
    
    init(product: Product) {
        self.product = product
        super.init(nibName: nil, bundle: nil)
        productDetailView.setDataToUI(product: product)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view = productDetailView
    }

    override func loadView() {
        super.loadView()
        view = productDetailView
    }
}
