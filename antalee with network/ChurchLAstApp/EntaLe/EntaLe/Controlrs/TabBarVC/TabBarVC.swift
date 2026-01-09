//
//  TabBarVC.swift
//  Kanz
//
//  Created by Mina Thabet on 05/03/2023.
//

import UIKit

class TabBarVC: UITabBarController {


    
    override func viewDidLoad() {
        super.viewDidLoad()
        initTabBar()
        // Do any additional setup after loading the view.
    }

}

//MARK:- Helpers
extension TabBarVC {
    func initTabBar() {
        addTabBarControllers()
        setTopPaddingToTabbarImages()
        setupFonts()
        addShadow()
        self.delegate = self
        // setupMiddleButton()
    }

    func addTabBarControllers() {
        let home = UINavigationController(rootViewController: Main2VC())
        home.navigationBar.isHidden = true
        home.tabBarItem = tabbarIcon(title: "Home", unselectedImage: "home_unsel", selectedImage: "home_sel")

        let myPoints = UINavigationController(rootViewController: MyPointVC())
        myPoints.navigationBar.isHidden = true
        myPoints.tabBarItem = tabbarIcon(title: "MyPoint", unselectedImage: "live_unsel", selectedImage: "live_sel")
        
        let myProfile = UINavigationController(rootViewController: HomeVC())
        myProfile.navigationBar.isHidden = true
        myProfile.tabBarItem = tabbarIcon(title: "My Profile", unselectedImage: "profile_unsel", selectedImage: "profile_sel")

        let tabBarList = [home, myPoints, myProfile]
        viewControllers = tabBarList
    }

    func setupFonts() {
        tabBar.barTintColor = .white
        tabBar.backgroundColor = .white
        tabBar.isTranslucent = false

        tabBar.tintColor = UIColor(hexString: "BD8032") // Selected image + text color
        tabBar.unselectedItemTintColor = UIColor(hexString: "343434") // Unselected image + text color
    }

    func setTopPaddingToTabbarImages() {
        for item in tabBar.items ?? [] {
            item.imageInsets = UIEdgeInsets(top: 3, left: 0, bottom: -3, right: 0)
        }
    }

    func addShadow() {
        tabBar.isTranslucent = false
        tabBar.layer.shadowColor = UIColor.darkGray.cgColor
        tabBar.layer.shadowRadius = 4
        tabBar.layer.shadowOpacity = 0.4
        tabBar.layer.shadowOffset = CGSize(width: 1, height: 1)
        tabBar.backgroundColor = UIColor.white
    }

    func tabbarIcon(title: String, unselectedImage: String, selectedImage: String) -> UITabBarItem {
        let icon = UITabBarItem(
            title: title,
            image: UIImage(named: unselectedImage)?.withRenderingMode(.alwaysTemplate),
            selectedImage: UIImage(named: selectedImage)?.withRenderingMode(.alwaysTemplate)
        )
        return icon
    }

}




//MARK:- UITabBar Controller Delegate
extension TabBarVC: UITabBarControllerDelegate {
    
    
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        
//        if tabBarController.selectedIndex == 1 {
//            if !Account.shared.isLoggedIn {
//                let vc = LoginVC()
//                vc.modalPresentationStyle = .fullScreen
//                present(vc, animated: true)
//                selectedIndex = 0
//
//            }
//        }
        
    }
    
    
}
