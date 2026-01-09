//
//  TabBarVC.swift
//  Kanz
//
//  Created by Mina Thabet on 05/03/2023.
//

import UIKit
import Alamofire


class TabBarVC: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initTabBar()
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
      
//        setupMiddleButton()
    }
    
    func addTabBarControllers() {
    
        let home = UINavigationController(rootViewController: Main2VC())
        home.navigationBar.isHidden = true
        home.tabBarItem = tabbarIcon(title: "Home".localized, unselectedImage: "homeUn", selectedImage: "homeSel")
        
        let cats = UINavigationController(rootViewController: AttendaceVC())
        cats.navigationBar.isHidden = true
        cats.tabBarItem = tabbarIcon(title: "Favourit".localized, unselectedImage: "likeUn", selectedImage: "likeSel")
                
        let addOccasions = UINavigationController(rootViewController: MyProfileVC()  )
        addOccasions.navigationBar.isHidden = true
        addOccasions.tabBarItem = tabbarIcon(title: "My_Booking".localized, unselectedImage: "calendarUn", selectedImage: "calendarSel")
        let tabBarList = [home,cats,addOccasions]

        
        viewControllers = tabBarList
    }
    
    func setupFonts() {
        tabBar.barTintColor = .white
//        tabBar.addRadius(radius: 5)
        tabBar.backgroundColor = .white
        tabBar.isTranslucent = false
        UITabBar.appearance().tintColor = UIColor(hexString: "4EBEB2")
        UITabBar.appearance().unselectedItemTintColor = UIColor(hexString: "9CA3AF")
        let attributesNormal = [
            NSAttributedString.Key.font: UIFont(name: localizedSitringFor(key: FontType.normal.rawValue), size: 12) ?? UIFont.systemFont(ofSize: 12, weight: .regular),
            NSAttributedString.Key.foregroundColor: UIColor(hexString: "9CA3AF")
        ]
        
        let attributesSelected = [
            NSAttributedString.Key.font: UIFont(name: FontType.medium.rawValue.localized, size: 12)  ?? UIFont.systemFont(ofSize: 12, weight: .medium),
            NSAttributedString.Key.foregroundColor: UIColor(hexString: "4EBEB2")
        ]
        
        UITabBarItem.appearance().setTitleTextAttributes(attributesNormal, for: .normal)
        UITabBarItem.appearance().setTitleTextAttributes(attributesSelected, for: .selected)

        
    }
    
    func setTopPaddingToTabbarImages() {
        for item in tabBar.items ?? [] {
            item.imageInsets.top = 3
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
    
    func tabbarIcon(title: String, unselectedImage: String, selectedImage: String) -> UITabBarItem{
        let icon = UITabBarItem(title: title, image: UIImage(named : unselectedImage)?.withRenderingMode(.alwaysOriginal), selectedImage: UIImage(named : selectedImage)?.withRenderingMode(.alwaysOriginal))
        return icon
    }
    
    // MARK: - Actions
    @objc private func menuButtonAction(sender: UIButton) {
        print("menu button")
            selectedIndex = 2
    }
    
    func creatChatRequest(){
        var param: Parameters = [:]
        APIServices.shared.getChatAPI(baseurl: Config.BASEURL,url: AllEndPoints.ChatList.rawValue, method: .get, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: URLEncoding.default) { (apiData: GenericResponse<ChatListModel>?, error) in
                if let error = error {
//                    self.displayMessage(message: error.localizedDescription, isError: true)
                }else{
                    if let model = apiData?.data{
                        let vc = WebViewVc()
                        vc.headerTitle = "Chat".localized
                        vc.urlLink = model.link ?? ""
                        vc.isFromChat = true
//                        self.navigationController?.pushViewController(vc, animated: true)
                        self.present(vc, animated: true)
                    }
                }
            }
        }
}



//MARK:- UITabBar Controller Delegate
extension TabBarVC: UITabBarControllerDelegate {
    
//    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
//        if let viewControllers = viewControllers, let index = viewControllers.firstIndex(of: viewController), index == 3, Account.shared.isLoggedIn {
//            // Perform the API call and navigation when the third tab is tapped
//            creatChatRequest()
//            self.tabBar.items?[3].badgeValue = nil
//            return false
//        }
//        return true
//    }
    
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        
        if tabBarController.selectedIndex == 2 || tabBarController.selectedIndex == 1 || tabBarController.selectedIndex == 3 || tabBarController.selectedIndex == 4
        {
            if !Account.shared.isLoggedIn {
                let vc = UINavigationController(rootViewController: LoginVC())
                present(vc, animated: true)
                selectedIndex = 0
            }
        }
        
    }
    
    
}
