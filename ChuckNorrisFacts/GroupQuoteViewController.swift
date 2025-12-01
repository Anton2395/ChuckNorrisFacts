//
//  GroupQuoteViewController.swift
//  ChuckNorrisFacts
//
//  Created by Toha Shilin on 30.11.25.
//

import UIKit

class GroupQuoteViewController: UITableViewController {
    var indexCategory: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }
    
    
    
    private var categories: [Category] {
        ChuckNorrisStorage.shared.getAllCategories()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }
    
    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        
        if let index = indexCategory {
            // число фактов в категории
            return categories[index].facts.count
        } else {
            // число категорий
            return categories.count
        }
    }
    
    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var config = UIListContentConfiguration.cell()
        
        if let index = indexCategory {
            // показываем факты категории
            let fact = categories[index].facts[indexPath.row]
            config.text = fact.value
            config.secondaryText = fact.createdAt.formatted()
        } else {
            // показываем категории
            let category = categories[indexPath.row]
            config.text = category.name
        }
        
        cell.contentConfiguration = config
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if indexCategory == nil {
            let vc = GroupQuoteViewController()
            vc.indexCategory = indexPath.row
            navigationController?.pushViewController(vc, animated: true)
        }
    }
}
