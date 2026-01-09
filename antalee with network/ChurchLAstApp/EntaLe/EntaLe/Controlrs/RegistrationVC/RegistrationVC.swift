//
//  RegistrationVC.swift
//  EntaLe
//
//  Created by Mina Thabet on 18/09/2025.
//

import UIKit
import IBAnimatable
import Alamofire

class RegistrationVC: UIViewController {
    private var isPasswordHidden = true
    private var isconfirmPasswordHidden = true
    
    @IBOutlet weak var configPassTF: UITextField!
    @IBOutlet weak var PassTF: UITextField!
    @IBOutlet weak var AddressTF: AnimatableTextView!
    @IBOutlet weak var DateTF: UITextField!
    @IBOutlet weak var GenderTF: UITextField!
    @IBOutlet weak var EmailTF: UITextField!
    @IBOutlet weak var PhoneTF: UITextField!
    @IBOutlet weak var NameTF: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
     // Do any additional setup after loading the view.
    }

    @IBAction func togglePassword(_ sender: Any) {
        isPasswordHidden.toggle()
        PassTF.isSecureTextEntry = isPasswordHidden
    }
    @IBAction func toggleConfirmPassword(_ sender: Any) {
        isPasswordHidden.toggle()
        configPassTF.isSecureTextEntry = isPasswordHidden
    }
    @IBAction func RegisterTB(_ sender: Any) {
        requestRegisterApi()
    }
    
    @IBAction func BAckAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
}


//MARK: - Helpers
extension RegistrationVC{
    
    func GoToMyProfileVC(){
        let profileVC = MyProfileVC(nibName: "MyProfileVC", bundle: nil)
        profileVC.modalPresentationStyle = .fullScreen
        present(profileVC, animated: true)
    }
    
    func NotEmpty(text : String)-> Bool{
        if(text.isEmpty)
        {
            return false
        }
        else
        { return true}
    }
    
    func showAlert(_ message: String) {
        let alert = UIAlertController(
            title: "Alert",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "ok", style: .default))
        self.present(alert, animated: true)
    }
    
    private func ValidateLoginField(phone: String? , Password: String? , name:String? , email :String? , address:String? , confirmpass :String?, date :String? , gender:String?) -> Bool{
        
        guard let phone = phone, !phone.isEmpty else {
            showAlert("Empty Phone Number")
               return false
           }
        guard let password = Password, !password.isEmpty else {
            showAlert("Empty Password")
               return false
           }
        guard let name = name, !name.isEmpty else {
            showAlert("Empty name")
               return false
           }
        guard let email = email, !email.isEmpty else {
            showAlert("Empty email")
               return false
           }
        guard let address = address, !address.isEmpty else {
            showAlert("Empty address")
               return false
           }
        guard let date = date, !date.isEmpty else {
            showAlert("Empty date of Birth")
               return false
           }
        guard let gender = gender, !gender.isEmpty else {
            showAlert("Empty gender")
               return false
           }
        return true
    }
    
    func validateData()-> Bool{
        if (NotEmpty(text: PhoneTF.text! ) && NotEmpty(text: PassTF.text!)  && NotEmpty(text: NameTF.text!) && NotEmpty(text: EmailTF.text!) && NotEmpty(text: GenderTF.text!) && NotEmpty(text: DateTF.text!) && NotEmpty(text: AddressTF.text!) && NotEmpty(text: configPassTF.text!) ){
            if( PassTF.text != configPassTF.text ){
                showAlert("اعد كتابه الباسوورد بشكل صحيح")
                return false
            }
            else{
                if((PassTF.text?.count ?? 0) < 8 || (configPassTF.text?.count ?? 0) < 8){
                    showAlert(" يجب  انا يحتوي الباسورد علي 8 خانات= ")
                    return false
                }
                else{
                    return true
                }}}
        
        else{
            showAlert("اكمل باقي البيانات ")
            return false
        }
    }
    
    func GoToLoginVC()
    {
        
        let Loginc = LogincVC(nibName: "LogincVC", bundle: nil)
        Loginc.modalPresentationStyle = .fullScreen
        present(Loginc, animated: true)
        
    }
}
    
    //MARK: - Networking
    extension RegistrationVC{
        
        func requestRegisterApi(){
            var param: Parameters = ["phoneNumber":PhoneTF.text ?? ""]
            param["password"] = PassTF.text ?? ""
            param["fullName"] = NameTF.text ?? ""
            param["email"] = EmailTF.text ?? ""
            param["gender"] = GenderTF.text ?? ""
            param["birthDate"] = DateTF.text ?? ""
            param["address"] = AddressTF.text ?? ""
            if (validateData()){
                APIServices.shared.getAPIData(endPointName: AllEndPoints.Register.rawValue, method: .post, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: JSONEncoding.default) { (apiData: Register? , error) in
                    
                    if let error = error {
                        print(error)
                    }else{
                        if let resp = apiData {
                            self.GoToLoginVC()
                        }
                    }
                }
            }
        }
    }
