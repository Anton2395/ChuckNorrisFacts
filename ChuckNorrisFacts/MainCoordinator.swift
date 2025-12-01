//
//  MainCoordinator.swift
//  ChuckNorrisFacts
//
//  Created by Toha Shilin on 30.11.25.
//

import UIKit

protocol Coordinator {
    var navigationController: UINavigationController { get set }
    
    func start()
}


class MainCoordinator: Coordinator {
    var navigationController: UINavigationController
    private var tabBarController: UITabBarController
    
    private var downloadVC: DownloadViewController?
    private var quoteListVC: QuoteListViewController?
    private var groupQuoteVC: GroupQuoteViewController?
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        navigationController.isNavigationBarHidden = false
        self.tabBarController = UITabBarController()
    }
    
    func start() {
        downloadVC = DownloadViewController()
        quoteListVC = QuoteListViewController()
        groupQuoteVC = GroupQuoteViewController()
        
    
        downloadVC?.tabBarItem =  UITabBarItem(
            title: "Load",
            image: UIImage(systemName: "arrow.down.circle"),
            selectedImage: UIImage(systemName: "arrow.down.circle.fill")
        )
        quoteListVC?.tabBarItem = UITabBarItem(
            title: "Facts",
            image: UIImage(systemName: "text.quote"),
            selectedImage: UIImage(systemName: "text.quote")
        )
        groupQuoteVC?.tabBarItem = UITabBarItem(
            title: "Category",
            image: UIImage(systemName: "square.grid.2x2"),
            selectedImage: UIImage(systemName: "square.grid.2x2.fill")
        )
        
        tabBarController.viewControllers = [downloadVC!, quoteListVC!, groupQuoteVC!]
        tabBarController.selectedIndex = 0
        navigationController.viewControllers = [tabBarController]
    }
}
