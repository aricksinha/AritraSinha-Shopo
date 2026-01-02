//
//  NetworkManager.swift
//  Shopo
//
//  Created by Aritra on 21/11/24.
//

protocol NetworkManagerProtocol {
    func getProducts(onCompletion: @escaping (Result<[Product], Error>) -> Void)
    func getProductByCategory(category: String, onCompletion: @escaping (Result<[Product], Error>) -> Void)
    func getCategory(onCompletion: @escaping (Result<[Category], Error>) -> Void)
}

final class NetworkManager: NetworkManagerProtocol {
    private let baseURL: String = "https://fakestoreapi.com"
    
    private enum Endpoint: String {
       case fetchAllProducts       = "/products"
       case fetchAllCategorys       = "/products/categories"
       case fetchProdudctByCategory = "/products/category/"
    }
    
    func getProducts(onCompletion: @escaping (Result<[Product], Error>) -> Void) {
        AlamofireService.shared.request(path: baseURL + Endpoint.fetchAllProducts.rawValue,
                                        onCompletion: onCompletion)
    }
    
    func getProductByCategory(category: String, onCompletion: @escaping (Result<[Product], Error>) -> Void) {
        AlamofireService.shared.request(path: baseURL + Endpoint.fetchProdudctByCategory.rawValue,
                                        onCompletion: onCompletion)
    }
    
    func getCategory(onCompletion: @escaping (Result<[Category], Error>) -> Void) {
        AlamofireService.shared.request(path: baseURL + Endpoint.fetchAllCategorys.rawValue,
                                        onCompletion: onCompletion)
    }
}

