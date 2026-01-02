//
//  AlamofireService.swift
//  Shopo
//
//  Created by Aritra on 21/11/24.
//

import Foundation

protocol ServiceProtocol {
    func request<T: Decodable>(path: String, onCompletion: @escaping (Result<T, Error>) -> Void)
}

final class AlamofireService: ServiceProtocol {
    static let shared = AlamofireService()
    private init() {}
    
    func request<T: Decodable>(path: String, onCompletion: @escaping (Result<T, Error>) -> Void) {
        guard let url = URL(string: path) else {
            onCompletion(.failure(NSError(domain: "Invalid URL", code: -1, userInfo: nil)))
            return
        }
        
        let urlRequest = URLRequest(url: url)
        URLSession.shared.dataTask(with: urlRequest) { data, response, error in
            if let error = error {
                onCompletion(.failure(error))
                return
            }
            
            guard let data = data else {
                let error = NSError(domain: "No data received", code: 0, userInfo: nil)
                onCompletion(.failure(error))
                return
            }
            
            do {
                let decodedData = try JSONDecoder().decode(T.self, from: data)
                DispatchQueue.main.async {
                    onCompletion(.success(decodedData))
                }
            } catch {
                DispatchQueue.main.async {
                    onCompletion(.failure(error))
                }
            }
        }.resume()
    }
}


