
import Alamofire
import UIKit

class LogincVC: UIViewController , UITextFieldDelegate {
    private var isPasswordHidden = true
    
    @IBOutlet weak var passwordTF: UITextField!
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var lblLogin: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblLogin.text = NSLocalizedString(lblLogin.text ?? "", comment: "")
        
    }
    
    @IBAction func togglePassword(_ sender: Any) {
        isPasswordHidden.toggle()
        passwordTF.isSecureTextEntry = isPasswordHidden
    }
    
    @IBAction func LoginAction(_ sender: Any) {
        if ValidateLoginField(phone: phoneTF.text, Password: passwordTF.text){
            requestLoginApi()
        }
    }
    
    
    @IBAction func btnSignUp(_ sender: Any) {
        let secondVC = RegistrationVC()
        secondVC.modalPresentationStyle = .fullScreen
        self.present(secondVC, animated: true)
    }
}


//MARK: - Helper
extension LogincVC {
    
//    private func ValidateLoginField() -> Bool{
//
//        if phoneTF.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == true{
//            //         self.onShowMessageWarning?(localizedSitringFor(key: "emptyPhoneNumber"))
//            return false
//        }
//
//        if passwordTF.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == true {
//            //         self.onShowMessageWarning?(localizedSitringFor(key: "emptyPhone"))
//            return false
//        }
//        return true
//    }
    private func ValidateLoginField(phone: String? , Password: String?) -> Bool{
        
        guard let phone = phone, !phone.isEmpty else {
            showAlert("Empty Phone Number")
               return false
           }

        guard let password = Password, !password.isEmpty else {
            showAlert("Empty Password")
               return false
           }
        return true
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
    
    func goToMain2VC() {
        let vc = TabBarVC()
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
}
    
//MARK: - Networking
extension LogincVC{
    func requestLoginApi(){
        
        var param: Parameters = ["password":passwordTF.text ?? ""]
        param["phoneNumber"] = phoneTF.text ?? ""
        
        APIServices.shared.getAPIData(endPointName: AllEndPoints.LOGIN.rawValue, method: .post, parameters: param, headers: headers, viewController: self, isLoading: true, encodingType: JSONEncoding.default) { (apiData: LoginResponse? , error) in
            
            if let error = error {
                print(error)
            }else{
                if let resp = apiData {
                    if (resp.isSuccess ?? false)
                    {
                        let userId = resp.userId
                        UserDefaults.standard.set(userId, forKey: "saved_id")
                        UserDefaults.standard.set(true, forKey: "isLoggedIn")
                        self.goToMain2VC()
                        
                    }
                }
            }
        }
    }
    
    }
