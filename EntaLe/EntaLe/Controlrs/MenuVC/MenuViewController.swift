//
//  MenuViewController.swift
//  EntaLe
//
//  Created by YoussefRomany on 19/12/2025.
//

import UIKit
import SideMenu
class MenuViewController: UIViewController {
    
    var sideMenu: SideMenuNavigationController?
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func CloseAction(_ sender: Any) {
        dismiss(animated: true)
    }
    
//    func setupSideMenu() {
//           let menuVC = MenuViewController(nibName: "MenuViewController", bundle: nil)
//
//           sideMenu = SideMenuNavigationController(rootViewController: menuVC)
//           sideMenu?.leftSide = true
//           sideMenu?.setNavigationBarHidden(true, animated: false)
//
//           SideMenuManager.default.leftMenuNavigationController = sideMenu
//           SideMenuManager.default.addPanGestureToPresent(toView: self.view)
//        sideMenu?.menuWidth = UIScreen.main.bounds.width * 0.75
//        sideMenu?.presentationStyle = .menuSlideIn
//       }

   
    }


