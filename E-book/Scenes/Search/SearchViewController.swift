//
//  SearchViewController.swift
//  E-book
//
//  Created by Elmar Ibrahimli on 24.07.24.
//

import UIKit
import SnapKit

class SearchViewController: UIViewController {
    
    private let spinner = Spinner()
    
    private let searchController: UISearchController = {
        let searchController = UISearchController()
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Введи запрос"
        return searchController
    }()
    
    private let tableView: UITableView = {
        let tv = UITableView()
        tv.register(SearchTableViewCell.self, forCellReuseIdentifier: SearchTableViewCell.identifier)
        tv.separatorStyle = .none
        return tv
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Поиск"

        setupView()
        setupConstraints()
        fetchData()
    }
    
    private func setupView() {
        view.backgroundColor = UIColor(red: 0.99, green: 0.96, blue: 0.95, alpha: 1.00)
        searchController.searchResultsUpdater = self
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        UIBarButtonItem.appearance(whenContainedInInstancesOf: [UISearchBar.self]).title = "Отмена"
        UIBarButtonItem.appearance(whenContainedInInstancesOf: [UISearchBar.self]).tintColor = UIColor(red: 0.56, green: 0.16, blue: 0.07, alpha: 1.00)
    }
    
    private func setupConstraints() {
        spinner.center = view.center
        
    }
    
    private func fetchData() {
        
    }

}

extension SearchViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        
    }
}
