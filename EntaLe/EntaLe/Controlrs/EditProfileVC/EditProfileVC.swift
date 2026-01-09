//
//  EditProfileVC.swift
//  EntaLe
//
//  Created by Mina Thabet on 18/09/2025.
//

import UIKit
import PhotosUI
import IBAnimatable
import SideMenu
import Alamofire

class EditProfileVC : UIViewController  , PHPickerViewControllerDelegate    {

    var sideMenu: SideMenuNavigationController?
    @IBOutlet weak var AddressTF: UITextField!
    @IBOutlet weak var MAilTF: UITextField!
    @IBOutlet weak var MobileTF: UITextField!
    @IBOutlet weak var NameTF: UITextField!
    @IBOutlet weak var Imgprofile: AnimatableImageView!
    var ArrOfPhotos = [UIImage]()
    override func viewDidLoad() {
        super.viewDidLoad()
        requestprofileApi()

    }

    @IBAction func MenuAction(_ sender: Any) {
      openSideMenu()
    }
    
    @IBAction func UpdateAction(_ sender: Any) {
        requestEditApi()
    }
    
    @IBAction func btnUpdateImage(_ sender: Any) {
        showAlert()
    }
    
    @IBAction func BackAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
}
//MARK: - Networking
extension EditProfileVC
{
    func requestEditApi(){
        
        let user_ID = UserDefaults.standard.string(forKey: "saved_id")
//        print ("id is :::\(user_ID)")
        var param: Parameters = ["fullName":NameTF.text ?? ""]
         param["userId"] = user_ID
        param["email"] = MAilTF.text ?? ""
        param["address"] = AddressTF.text ?? ""
        param["phoneNumber"] = MobileTF.text ?? ""
        param["gender"] = "male"
        param["role"] = "user"
        param["birthDate"] = "2025-12-18T12:29:53"
        APIServices.shared.getAPIData(endPointName: AllEndPoints.updateProfile.rawValue, method: .put, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: JSONEncoding.default) { (apiData: EmptyResponse? , error) in
            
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
    func requestprofileApi(){
        let user_ID = UserDefaults.standard.string(forKey: "saved_id")
        var param: Parameters = [:]
        
        APIServices.shared.getAPIData(endPointName: AllEndPoints.user_profile.rawValue+"/"+user_ID!, method: .get, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: URLEncoding.queryString) { (apiData: user_profile? , error) in
            
            if let error = error
            {
                
                print("error is:\(error)")
            }
            else
            {
                if let resp = apiData
                {
                    
                    self.NameTF.text = resp.fullName!
                    self.MAilTF.text = resp.email!
                    self.AddressTF.text = resp.address!
                    self.MobileTF.text = resp.phoneNumber!
                }
                    else{
                        
                        
                    }
                    
                    
                }
                
            }
        }
        }

    

extension EditProfileVC
{
    
    func showAlert()
    {
        let alert = UIAlertController(title: "Take photo from", message:nil , preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Camera", style: .default , handler: {action in
            self.takePhoto(type: .camera)
        }))
        alert.addAction(UIAlertAction(title: "Take From Gallary", style: .default , handler: {action in
            self.takePhoto(type: .photoLibrary)
        }))
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel , handler:nil ))
        present(alert , animated: true , completion: nil)
    }
    func takePhoto(type :UIImagePickerController.SourceType)
    {
        var config = PHPickerConfiguration()
        config.filter = .images
        config.selectionLimit = 1
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self
        present(picker, animated: true , completion: nil)
    }
    func picker(_ picker: PHPickerViewController , didFinishPicking results: [PHPickerResult]) {
        dismiss(animated: true , completion: nil)
        for result in results {
            result.itemProvider.loadObject(ofClass: UIImage.self, completionHandler: {(image , error)  in
                if let image = image as? UIImage {
                    DispatchQueue.main.async {
                        self.Imgprofile.image = image
                    }
                }
                else{
                    print("Error")
                    
                }
            })
        }
    }
    
    
    func showSimpleAlert(_ message: String) {
        let alert = UIAlertController(
            title: "تنبيه",
            message: message,
            preferredStyle: .alert
        )
                                                                                                        
        alert.addAction(UIAlertAction(title: "حسناً", style: .default))
        self.present(alert, animated: true)
    }
    
}


