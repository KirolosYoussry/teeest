//
//  MyProfileVC.swift
//  EntaLe
//
//  Created by Mina Thabet on 19/09/2025.
//

import UIKit
import IBAnimatable
import SDWebImage
import Alamofire
class MyProfileVC: UIViewController {

    @IBOutlet weak var lblDateOfBirth: AnimatableLabel!
    @IBOutlet weak var lblAddress: AnimatableLabel!
    @IBOutlet weak var lblEmail: AnimatableLabel!
    @IBOutlet weak var lblPhoneNumber: AnimatableLabel!
    @IBOutlet weak var lblGender: AnimatableLabel!
    @IBOutlet weak var lblName: AnimatableLabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        requestLoginApi()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func MenuAction(_ sender: Any) {
        openSideMenu()
    }
    @IBAction func BackAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
}

extension MyProfileVC{
    func requestLoginApi(){
        let user_ID = UserDefaults.standard.string(forKey: "saved_id")
//        print("my id is : \(user_ID)" )
        var param: Parameters = [:]
        
        APIServices.shared.getAPIData(endPointName: AllEndPoints.user_profile.rawValue+"/"+user_ID!, method: .get, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: URLEncoding.queryString) { (apiData: user_profile? , error) in
            
            if let error = error
            {
                print(error)
            }
            else
            {
                if let resp = apiData
                {
                self.lblName.text =  resp.fullName!
                self.lblEmail.text = resp.email!
                self.lblGender.text = "\(resp.gender)"
                self.lblAddress.text = resp.address!
                self.lblPhoneNumber.text = resp.phoneNumber!
                self.lblDateOfBirth.text =  resp.birthDate!
                }
                }
            }
        }
}


