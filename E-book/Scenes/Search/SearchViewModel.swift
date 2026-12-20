//
//  SearchViewModel.swift
//  E-book
//
//  Created by Elmar Ibrahimli on 27.08.24.
//

import Foundation

final class SearchViewModel {
    var categories = [Category]()
    
    func categories(completion: @escaping (Bool) -> Void) {
        APICaller.request(endpoint: "categories", type: [Category].self, method: .GET)
        {[weak self] result in
            switch result {
            case let .success(data):
                self?.categories = data
                completion(true)
            case .failure(_):
                completion(false)
            }
        }
    }
}
