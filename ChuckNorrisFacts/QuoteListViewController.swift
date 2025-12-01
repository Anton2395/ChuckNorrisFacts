//
//  QuoteListViewController.swift
//  ChuckNorrisFacts
//
//  Created by Toha Shilin on 30.11.25.
//

import UIKit

class QuoteListViewController: UITableViewController {
    private var facts: [ChuckFact] {
        ChuckNorrisStorage.shared.getAllFacts()
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }


    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return facts.count
    }


    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var config = UIListContentConfiguration.cell()
        config.text = facts[indexPath.row].value
        config.secondaryText = facts[indexPath.row].createdAt.formatted()
        cell.contentConfiguration = config
        return cell
    }
}
