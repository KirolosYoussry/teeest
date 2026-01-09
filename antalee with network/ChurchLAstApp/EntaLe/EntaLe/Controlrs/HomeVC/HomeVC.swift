//
//  ViewController.swift
//  EntaLe
//
//  Created by Mina Thabet on 23/09/2025.
//

import UIKit
import IBAnimatable

class HomeVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

    }

    
    @IBAction func LogOutAction(_ sender: Any) {
        logout()
    }
    
    @IBAction func AttendanceAction(_ sender: Any) {
    }
    
    @IBAction func changePassAction(_ sender: Any) {
        goTochangepass()
    }
    
    @IBAction func EditprofileAction(_ sender: Any) {
        GoToEditProfileVC()
    }
    
    @IBAction func BackAction(_ sender: Any) {
        tabBarController?.selectedIndex = 0
    }
    @IBAction func Myprofileaction(_ sender: Any) {
        goToProfile()
    }
}

//MARK:- Helpers
extension HomeVC{
    func logout() {
        let defaults = UserDefaults.standard
        defaults.removeObject(forKey: "token")
        defaults.removeObject(forKey: "saved_id")
        defaults.set(false, forKey: "isLoggedIn")
        defaults.synchronize()
        goToLogin()
    }
    
    func goToLogin(){
        let loginVC = LogincVC(nibName: "LogincVC", bundle: nil)
        loginVC.modalPresentationStyle = .fullScreen
        present(loginVC, animated: true)
    }
    
    func goToProfile(){
        let profileVC = MyProfileVC(nibName: "MyProfileVC", bundle: nil)
        profileVC.modalPresentationStyle = .fullScreen
        present(profileVC, animated: true)
    }
    
    func GoToEditProfileVC(){
        let profileVC = EditProfileVC(nibName: "EditProfileVC", bundle: nil)
        profileVC.modalPresentationStyle = .fullScreen
        present(profileVC, animated: true)
       }
    
    func goTochangepass(){
        let loginVC = ChangePasswordVC(nibName: "ChangePasswordVC", bundle: nil)
        loginVC.modalPresentationStyle = .fullScreen
        present(loginVC, animated: true)
    }
}
