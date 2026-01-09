//
//  ChangePasswordVC.swift
//  EntaLe
//
//  Created by Mina Thabet on 18/09/2025.
//

import UIKit
import Alamofire
class ChangePasswordVC: UIViewController {

    @IBOutlet weak var NewPassTF: UITextField!
    @IBOutlet weak var ConfirmNewPassTF: UITextField!
    @IBOutlet weak var OldPassTF: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

    }


    @IBAction func BackAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    @IBAction func UpdateAction(_ sender: Any) {
        checkData()
    }
    
    @IBAction func MenuAction(_ sender: Any) {
        openSideMenu()
    }
}

//MARK: -Networking
extension ChangePasswordVC{
    func requestChangePassApi(){
        
        let user_ID = UserDefaults.standard.string(forKey: "saved_id")
            var param: Parameters = ["oldPassword":OldPassTF.text ?? ""]
            param["newPassword"] = NewPassTF.text ?? ""
            APIServices.shared.getAPIData(endPointName: AllEndPoints.change_pass .rawValue +  "/" + user_ID!, method: .put, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: JSONEncoding.default) { (apiData: EmptyResponse? , error) in
                
                if let error = error {
                    
                    print("error is:\(error)")  }
                else{
                    print("enter data ")
                    //                if let resp = apiData {
                    //                    let userId = resp.userId
                    self.showSimpleAlert("  تم التعديل بنجاح")
                    //                }
                }
                
            }
        
    }
}



    extension ChangePasswordVC{
        func showSimpleAlert(_ message: String) {
            let alert = UIAlertController(
                title: "تنبيه",
                message: message,
                preferredStyle: .alert
            )
            
            alert.addAction(UIAlertAction(title: "حسناً", style: .default))
            self.present(alert, animated: true)
        }
        func checkData()
        {
            let text1 = NewPassTF.text ?? ""
            let text2 = ConfirmNewPassTF.text ?? ""
            if(text1 == text2){
                requestChangePassApi()
            }
            else
            { self.showSimpleAlert("  pass and confirm pass must be the same ")}
             
            
        }
    }
