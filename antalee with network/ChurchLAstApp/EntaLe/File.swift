//
//  File.swift
//  EntaLe
//
//  Created by YoussefRomany on 23/12/2025.
//

import Foundation
import UIKit
import SideMenu

extension UIViewController {

//    func openSideMenu() {
//        let menuVC = MenuViewController(nibName: "MenuViewController", bundle: nil)
//        let menu = SideMenuNavigationController(rootViewController: menuVC)
//        menu.leftSide = true
//        menu.menuWidth = UIScreen.main.bounds.width * 0.75
//        present(menu, animated: true)
//    }
    func setupSideMenu() -> SideMenuNavigationController {
            let menuVC = MenuViewController(nibName: "MenuViewController", bundle: nil)
            
            let menu = SideMenuNavigationController(rootViewController: menuVC)
            menu.leftSide = true
            menu.presentationStyle = .menuSlideIn
            menu.presentationStyle.backgroundColor = .black.withAlphaComponent(0.4)
            menu.menuWidth = UIScreen.main.bounds.width * 0.60

            return menu
        }

        func openSideMenu() {
            let menu = setupSideMenu()
            present(menu, animated: true)
        }
}
