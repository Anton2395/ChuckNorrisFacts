//
//  DownloadViewController.swift
//  ChuckNorrisFacts
//
//  Created by Toha Shilin on 30.11.25.
//

import UIKit

class DownloadViewController: UIViewController {
    private var loadedFact: Fact? = nil
    
    private lazy var downloadButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Load", for: .normal)
        button.backgroundColor = .gray
        button.layer.cornerRadius = 4
        button.addTarget(self, action: #selector(tapToLoadFact), for: .touchUpInside)
        return button
    }()
    
    private lazy var saveButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Save", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.backgroundColor = .green
        button.addTarget(self, action: #selector(tapSaveFact), for: .touchUpInside)
        button.layer.cornerRadius = 4
        button.isHidden = true
        return button
    }()
    
    private lazy var factText: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.isHidden = true
        return label
    }()
    
    private lazy var categoryText: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.isHidden = true
        return label
    }()
    
    @objc func tapToLoadFact() {
        
        print("try load")
        NetworkService.loadFact { [weak self] result in
            guard let self = self else {
                return
            }
            switch result {
            case .success(let fact):
                DispatchQueue.main.async {
                    self.factText.text = "Fact: \(fact.value)"
                    self.categoryText.text = "Category: \(fact.categories.joined(separator: ", "))"
                    if fact.categories.count == 0 {
                        self.categoryText.text = "Category: Other"
                        self.saveButton.isHidden = false
                        self.factText.isHidden = false
                        self.categoryText.isHidden = false
                    }
                }
                self.loadedFact = fact
            case .failure(let error):
                print(error)
            }
        }
    }
    
    @objc func tapSaveFact() {
        guard let fact = loadedFact else {
            return
        }
        ChuckNorrisStorage.shared.saveFact(fact)
        self.saveButton.isHidden = true
        self.factText.isHidden = true
        self.categoryText.isHidden = true
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        addSubviews()
        setupConstraints()
    }
    
    func addSubviews() {
        view.addSubview(downloadButton)
        view.addSubview(saveButton)
        view.addSubview(factText)
        view.addSubview(categoryText)
    }
    
    func setupConstraints() {
        let safeArea = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            downloadButton.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 20),
            downloadButton.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -20),
            downloadButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 50),
            downloadButton.heightAnchor.constraint(equalToConstant: 50),
            
            factText.topAnchor.constraint(equalTo: downloadButton.bottomAnchor, constant: 50),
            factText.leadingAnchor.constraint(equalTo: downloadButton.leadingAnchor),
            factText.trailingAnchor.constraint(equalTo: downloadButton.trailingAnchor),
            factText.heightAnchor.constraint(equalToConstant: 50),
            
            categoryText.topAnchor.constraint(equalTo: factText.bottomAnchor, constant: 20),
            categoryText.leadingAnchor.constraint(equalTo: factText.leadingAnchor),
            categoryText.trailingAnchor.constraint(equalTo: factText.trailingAnchor),
            categoryText.heightAnchor.constraint(equalToConstant: 30),
            
            saveButton.topAnchor.constraint(equalTo: categoryText.bottomAnchor, constant: 30),
            saveButton.leadingAnchor.constraint(equalTo: categoryText.leadingAnchor),
            saveButton.trailingAnchor.constraint(equalTo: categoryText.trailingAnchor),
            saveButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    

}
