////
////  AccountRepo.swift
////  CellsApp
////
////  Created by Mina Thabet on 20/11/2022.
////
//
//import Foundation
//
//protocol AccountNetworkProtocol {
//    func login(parameters: [String: Any], completionHandler: @escaping (BaseResponse?, String?)->())
//    func register(parameters: [String: Any], completionHandler: @escaping (BaseResponse?, String?)->())
//    func forgetPassword(email: String, completionHandler: @escaping (BaseResponse?, String?)->())
//    func getUserProfile(parameters: [String: Any],completionHandler: @escaping (UserModel?, String?)->())
//    func updateUserProfile(parameters: [String: Any], completionHandler: @escaping (BaseResponse?, String?)->())
//    func changePassword(parameters: [String: String], completionHandler: @escaping (BaseResponse?, String?)->())
//    func logout(parameters: [String: Any], completionHandler: @escaping (BaseResponse?, String?)->())
//    func updateDeviceToken(parameters: [String: Any], completionHandler: @escaping (BaseResponse?, String?)->())
//    func verifyMobile(parameters: [String: String], completionHandler: @escaping (BaseResponse?, String?)->())
//    func resendCode(parameters: [String: String], completionHandler: @escaping (BaseResponse?, String?)->())
//    
//    func getMyNotifications(parameters: [String: Any],completionHandler: @escaping ([NotificationModel]?, String?)->())
//    func clearNotificationCounter(completionHandler: @escaping (BaseResponse?, String?)->())
//    func saveFamilyMember(parameters: [String: Any], completionHandler: @escaping (BaseResponse?, String?)->())
//    func getFamilyMember(completionHandler: @escaping (BaseResponse?, String?)->())
//    func getFamilyMemberRelationshipTypes(completionHandler: @escaping ([BaseResponseValuesModel]?, String?)->())
//    func getMyFamilyMember(completionHandler: @escaping ([UserModel]?, String?)->())
//    func getDoctorProfile(completionHandler: @escaping (UserModel?, String?)->())
//    func updateDoctorProfile(parameters: [String: Any], completionHandler: @escaping (BaseResponse?, String?)->())
//    func postDeleteAccount( completionHandler: @escaping (BaseResponse?, String?)->())
//
//}
//
//
//extension GeneralRepo: AccountNetworkProtocol {
//    
//    func clearNotificationCounter(completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postClearUserNotification, responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    
//    func getMyNotifications(parameters: [String : Any], completionHandler: @escaping ([NotificationModel]?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.getMyNotifications(parameters: parameters), responseModel: [NotificationModel].self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func updateDoctorProfile(parameters: [String : Any], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postUpdateDoctorProfile(parameters: parameters), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//
//    
//    func saveFamilyMember(parameters: [String : Any], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postSaveFamilyMember(parameters: parameters), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func getFamilyMember(completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.getFamilyMember, responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func getFamilyMemberRelationshipTypes(completionHandler: @escaping ([BaseResponseValuesModel]?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.getFamilyMemberRelationshipTypes, responseModel: [BaseResponseValuesModel].self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func getMyFamilyMember(completionHandler: @escaping ([UserModel]?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.getMyFamilyMember, responseModel: [UserModel].self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func getDoctorProfile(completionHandler: @escaping (UserModel?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.getDoctorProfile, responseModel: UserModel.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    
//    func login(parameters: [String : Any], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postLogin(parameters: parameters), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func register(parameters: [String : Any], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postRegister(parameters: parameters), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func forgetPassword(email: String, completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postForgetPassword(email: email), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func getUserProfile(parameters: [String : Any] = [:],completionHandler: @escaping (UserModel?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.getUserProfile(parameters: parameters), responseModel: UserModel.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func updateUserProfile(parameters: [String : Any], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postUpdateProfile(parameters: parameters), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func changePassword(parameters: [String : String], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postChangePassword(parameters: parameters), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func logout(parameters: [String : Any], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        
//        let logoutParams : [String : Any] = ["deviceType" : 1, "token" : UserDefaults.standard.string(forKey: "deviceToken") ?? ""]
//        
//        RequestManager.beginRequest(withTarget: AccountApi.getLogout(parameters: logoutParams), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func updateDeviceToken(parameters: [String : Any], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        
//        let deviceTokenParams : [String : Any] = ["DeviceType" : 1, "DeviceId" : "\(deviceID)-\(Bundle.main.bundleIdentifier ?? "")", "Token" : UserDefaults.standard.string(forKey: "deviceToken") ?? "", "lang" : L102Language.currentAppleLanguage() == "ar" ? "ar" : "en", "UserType" : appUserType.rawValue]
//        
//        RequestManager.beginRequest(withTarget: AccountApi.postUpdateDeviceToken(parameters: deviceTokenParams), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func verifyMobile(parameters: [String : String], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postVerifyNumber(parameters: parameters), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func resendCode(parameters: [String : String], completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postResendCode(parameters: parameters), responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//    func postDeleteAccount(completionHandler: @escaping (BaseResponse?, String?) -> ()) {
//        RequestManager.beginRequest(withTarget: AccountApi.postDeleteAccount, responseModel: BaseResponse.self) { (respone, errorMessage) in
//            completionHandler(respone, errorMessage)
//        }
//    }
//    
//}
