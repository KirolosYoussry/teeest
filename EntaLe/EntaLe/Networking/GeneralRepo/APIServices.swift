//
//  APIServices.swift
//  SalonAndAssistant
//
//  Created by AhmedAbuelmagd on 23/08/2023.
//
import Alamofire
import UIKit

class APIServices{
    //MARK: - SingleTones
    static let shared = APIServices()
    
    


    
    
    //MARK: - Get Data API
    func getChatTokenData<T: Codable>(url: String, method: HTTPMethod, parameters: Parameters?, headers: HTTPHeaders?, viewController: UIViewController = UIViewController(), isLoading: Bool,encodingType: ParameterEncoding? = JSONEncoding.default, completion: @escaping (T?, Error?)->()) {
        if isLoading == true {
            //            DispatchQueue.main.async {
            showLoaderForController(controller: viewController)
            //            }
        }
        
        var link = ""
        if isLiveEnv{
            link = "https://app.mabet.com.sa/chat/api/v2/"
        }else{
            link = "https://mabet.dev/chat/api/v2/"
        }
        // live

        print(parameters, "this is parameters")
        print("\(link)"+url, "this is URL")
        print(headers, "this is headers")
        
        AF.request("\(link)"+url, method: method, parameters: parameters, encoding: encodingType ?? JSONEncoding.default, headers: headers)
        //            .validate(statusCode: 200 ..< 300)
            .responseString { (response) in
                switch response.result {
                case .success(let value):
                    if isLoading{
                        //                            mainQueue {
                        hideLoaderForController(controller: viewController)
                        //                            }
                        
                    }
                    print(value, "response from ",url)
                    print(response.response?.statusCode, "statusCode")
                    do {
                        guard let data = response.data else {return}

                        let dataSuccess = try JSONDecoder().decode(T.self, from: data)

                        completion(dataSuccess,nil)
                    }catch let error {
                        print(error)
                    }
                case .failure(let error):
                    print(error)
                    if isLoading{
                        //                        DispatchQueue.main.async {
                        hideLoaderForController(controller: viewController)
                        //                        }
                    }
                    completion(nil,error)
                }
            }
    }
    
    //MARK: - Get Data API
    func getAPIData<T: Codable>(endPointName: String, method: HTTPMethod, parameters: Parameters?, headers: HTTPHeaders?, viewController: UIViewController = UIViewController(), isLoading: Bool,encodingType: ParameterEncoding? = JSONEncoding.default, completion: @escaping (T?, Error?)->()) {
        if isLoading == true {
            //            DispatchQueue.main.async {
            showLoaderForController(controller: viewController)
            //            }
        }
        
        print(parameters, "this is parameters")
        print(Config.BASEURL+endPointName, "this is URL")
        print(headers, "this is headers")
        
        
        AF.request(Config.BASEURL+endPointName, method: method, parameters: parameters, encoding: encodingType ?? JSONEncoding.default, headers: headers)
        //            .validate(statusCode: 200 ..< 300)
            .responseString { (response) in
                switch response.result {
                case .success(let value):
                    if isLoading{
                        //                            mainQueue {
                        hideLoaderForController(controller: viewController)
                        //                            }
                        
                    }
                    print(value, "response from ",endPointName)
                    print(response.response?.statusCode, "statusCode")
                    do {
                        guard let data = response.data else {return}

                        let dataSuccess = try JSONDecoder().decode(T.self, from: data)

                        completion(dataSuccess,nil)
                    }catch let error {
                        print(error)
                    }
                case .failure(let error):
                    print(error)
                    if isLoading{
                        //                        DispatchQueue.main.async {
                        hideLoaderForController(controller: viewController)
                        //                        }
                    }
                    completion(nil,error)
                }
            }
    }
    
    
    //MARK: - Get Data API
    func getAPIDataTestChat<T: Codable>(url: String, method: HTTPMethod, parameters: Parameters?, headers: HTTPHeaders?, viewController: UIViewController = UIViewController(), isLoading: Bool,encodingType: ParameterEncoding? = JSONEncoding.default, completion: @escaping (T?, Error?)->()) {
        if isLoading == true {
            //            DispatchQueue.main.async {
            showLoaderForController(controller: viewController)
            //            }
        }
        
        print(parameters, "this is parameters")
        print(Config.BASEURL+url, "this is URL")
        print(headers, "this is headers")
        
        
        AF.request(url, method: method, parameters: parameters, encoding: encodingType ?? JSONEncoding.default, headers: headers)
        //            .validate(statusCode: 200 ..< 300)
            .responseString { (response) in
                switch response.result {
                case .success(let value):
                    if isLoading{
                        //                            mainQueue {
                        hideLoaderForController(controller: viewController)
                        //                            }
                        
                    }
                    print(response.response?.statusCode, "statusCode")
                    do {
                        guard let data = response.data else {return}
                        
                        let dataSuccess = try JSONDecoder().decode(T.self, from: data)
                        completion(dataSuccess,nil)
                    }catch let error {
                        print(error)
                    }
                case .failure(let error):
                    print(error)
                    if isLoading{
                        //                        DispatchQueue.main.async {
                        hideLoaderForController(controller: viewController)
                        //                        }
                    }
                    completion(nil,error)
                }
            }
    }
    
    //MARK: -   Multi Form Data
    //MARK: - Multi Form Data
    func APIDataWithMultipart<T: Codable, E: Codable>(url: String?, parameters: [String: Any], httpMethod: HTTPMethod?, imageFile: UIImage?, headers: HTTPHeaders?, parent: UIViewController, completion: @escaping (T?, E?, Error?) -> Void) {
        // Ensure we have a valid image file to upload
        print("fffffffffffff", Config.BASEURL + (url ?? ""))
        print(parameters, "this is parameters")
        print(headers, "this is headers")
        
        // Show loader
        DispatchQueue.main.async {
            showLoaderForController(controller: parent)
        }
        
        AF.upload(multipartFormData: { (multipartFormData) in
            // Append parameters
            for (key, value) in parameters {
                if let stringValue = value as? String {
                    multipartFormData.append(Data(stringValue.utf8), withName: key)
                } else if let intValue = value as? Int {
                    multipartFormData.append(Data("\(intValue)".utf8), withName: key)
                } else if let boolValue = value as? Bool {
                    multipartFormData.append(Data((boolValue ? "true" : "false").utf8), withName: key)
                }
            }
            print(multipartFormData, "this is multipartFormData")
            
            
            // Append image data
            //            multipartFormData.append(imageData, withName: "img", fileName: "\(Int.random(in: 1..<100000)).jpg", mimeType: "image/jpeg")
            
        }, to: Config.BASEURL + (url ?? ""), method: httpMethod ?? .post, headers: headers).responseJSON { (response) in
            // Hide loader
            DispatchQueue.main.async {
                hideLoaderForController(controller: parent)
            }
            
            let responseStatusCode = response.response?.statusCode ?? 0
            if responseStatusCode == 200 {
                do {
                    guard let data = response.data else { return }
                    let responseData = try JSONDecoder().decode(T?.self, from: data)
                    print("responseData: \(responseData)")
                    
                    completion(responseData, nil, nil)
                } catch let error {
                    print("Decoding error: \(error)")
                    completion(nil, nil, error)
                }
            } else if responseStatusCode > 300 {
                do {
                    guard let data = response.data else { return }
                    let responseData = try JSONDecoder().decode(E?.self, from: data)
                    print("responseData: \(responseData)")
                    
                    completion(nil, responseData, nil)
                } catch let error {
                    print("Decoding error: \(error)")
                    completion(nil, nil, error)
                }
            } else {
                let error = NSError(domain: "", code: responseStatusCode, userInfo: [NSLocalizedDescriptionKey: "Unexpected status code"])
                completion(nil, nil, error)
            }
        }
    }
    
    
    //MARK: - Post Image With Parameter MultiPart
    func PostImageWithParametersAPI<T: Codable, E: Codable>(url: String?, parameters:[String: Any], httpMethod: HTTPMethod?, header: HTTPHeaders?, myImage: [UIImage], imageParameterName: String ,viewController: UIViewController, isLoading: Bool, completion: @escaping(T?,E?,Error?)-> Void) {
        if isLoading == true {
            DispatchQueue.main.async {
                showLoaderForController(controller: viewController)
            }
        }
        print(parameters, "this is parameters")
        print(url, "this is URL")
        print(headers, "this is headers")
        AF.upload(multipartFormData: { (multiFormData) in
            
            for item in myImage{
                if let imageCompressed = item.jpegData(compressionQuality: 0.5) {
                    multiFormData.append(imageCompressed, withName: imageParameterName, fileName: "\(Date().timeIntervalSince1970).jpg", mimeType: "image/jpeg")
                    print("hbweucbwhbcjhdscbsjhdcbdhjscbs")
                }
            }
            
            for (key,value) in parameters {
                if (value as AnyObject).isKind(of: NSArray.self)  {
                    let arrayObj = value as! NSArray
                    let count : Int = arrayObj.count
                    for i in 0 ..< count
                    {
                        let value = arrayObj[i] as? String ?? ""
                        let valueObj = value
                        let keyObj = key + "[" + String(i) + "]"
                        multiFormData.append(valueObj.data(using: String.Encoding.utf8)!, withName: keyObj)
                    }
                } else {
                    multiFormData.append("\(value)".data(using: .utf8)!, withName: key)
                }
            }
        }, to: url ?? "",method: httpMethod ?? .post, headers: header)
        .validate(statusCode: 200 ..< 300)
        .responseJSON { (response) in
            switch response.result {
            case .success(let value):
                if isLoading == true {
                    DispatchQueue.main.async {
                        hideLoaderForController(controller: viewController)
                    }
                }
                print(value)
                do {
                    guard let data = response.data else {return}
                    let dataSuccess = try JSONDecoder().decode(T.self, from: data)
                    completion(dataSuccess,nil,nil)
                }catch let error {
                    print(error)
                }
            case .failure(let error):
                print(error)
                if isLoading == true {
                    DispatchQueue.main.async {
                        hideLoaderForController(controller: viewController)
                    }
                }
                let statuesCode = response.response?.statusCode ?? 0
                if statuesCode > 300
                {
                    // try and catch with do on the error model
                    do{
                        //guard let on the response date if the data equal nill
                        guard let data = response.data else {return}
                        print(data)
                        let responseError = try JSONDecoder().decode(E?.self, from: data)
                        completion(nil,responseError,nil)
                    }catch let jsonError{
                        print(jsonError)
                    }
                }
                else
                {
                    completion(nil,nil,error)
                }
            }
        }
    }
    
    
    //MARK: - Post Image With Parameter MultiPart
    func EditOcassionImageWithParametersAPI<T: Codable, E: Codable>(url: String?, parameters:[String: Any], httpMethod: HTTPMethod?, header: HTTPHeaders?, myImage: [UIImage], imageParameterName: String ,viewController: UIViewController, isLoading: Bool, completion: @escaping(T?,E?,Error?)-> Void) {
        if isLoading == true {
            DispatchQueue.main.async {
                showLoaderForController(controller: viewController)
            }
        }
        print(parameters, "this is parameters")
        print(url, "this is URL")
        print(headers, "this is headers")
        AF.upload(multipartFormData: { (multiFormData) in
            
            for item in myImage{
                if let imageCompressed = item.jpegData(compressionQuality: 0.5) {
                    multiFormData.append(imageCompressed, withName: imageParameterName, fileName: "\(Date().timeIntervalSince1970).jpg", mimeType: "image/jpeg")
                    print("hbweucbwhbcjhdscbsjhdcbdhjscbs")
                }
            }
            
            for (key,value) in parameters {
                if (value as AnyObject).isKind(of: NSArray.self)  {
                    let arrayObj = value as! NSArray
                    let count : Int = arrayObj.count
                    for i in 0 ..< count
                    {
                        let value = arrayObj[i] as? String ?? ""
                        let valueObj = value
                        let keyObj = key + "[" + String(i) + "]"
                        multiFormData.append(valueObj.data(using: String.Encoding.utf8)!, withName: keyObj)
                    }
                } else {
                    multiFormData.append("\(value)".data(using: .utf8)!, withName: key)
                }
            }
        }, to: url ?? "",method: httpMethod ?? .post, headers: header)
        .validate(statusCode: 200 ..< 300)
        .responseJSON { (response) in
            switch response.result {
            case .success(let value):
                if isLoading == true {
                    DispatchQueue.main.async {
                        hideLoaderForController(controller: viewController)
//                        displayMessage(message:  "UpdatedSuccessfully".localized, messageError: false)
                        let vc = TabBarVC()
                        window?.rootViewController = vc
                        window?.makeKeyAndVisible()
                        
                        
                    }
                }
                print(value)
                do {
                    guard let data = response.data else {return}
                    let dataSuccess = try JSONDecoder().decode(T.self, from: data)
                    completion(dataSuccess,nil,nil)
                }catch let error {
                    print(error)
                }
            case .failure(let error):
                print(error)
                if isLoading == true {
                    DispatchQueue.main.async {
                        hideLoaderForController(controller: viewController)
                    }
                }
                let statuesCode = response.response?.statusCode ?? 0
                if statuesCode > 300
                {
                    // try and catch with do on the error model
                    do{
                        //guard let on the response date if the data equal nill
                        guard let data = response.data else {return}
                        print(data)
                        let responseError = try JSONDecoder().decode(E?.self, from: data)
                        completion(nil,responseError,nil)
                    }catch let jsonError{
                        print(jsonError)
                    }
                }
                else
                {
                    completion(nil,nil,error)
                }
            }
        }
    }
}



var headers: HTTPHeaders {
    return ["Accept":"application/json", "Accept-Language": L102Language.currentAppleLanguage()]
}



// MARK: - loader
//extension UIViewController {
func showLoaderForController(controller: UIViewController){
    //DispatchQueue.main.async(execute: {
//    let loader = Bundle.main.loadNibNamed("LoaderView", owner: controller, options: nil)?.last as! LoaderView
//    loader.translatesAutoresizingMaskIntoConstraints = false
//    loader.tag = 4000
//    controller.view.addSubview(loader)
//    
//    // Center the loader in the view
//    NSLayoutConstraint.activate([
//        loader.centerXAnchor.constraint(equalTo: controller.view.centerXAnchor),
//        loader.centerYAnchor.constraint(equalTo: controller.view.centerYAnchor),
//        loader.widthAnchor.constraint(equalToConstant: screenWidth),
//        loader.heightAnchor.constraint(equalToConstant: screenHeight)
//    ])
//    loader.showLoader()
    //})
}

func hideLoaderForController(controller: UIViewController){
    //DispatchQueue.main.async(execute: {
    if let view = controller.view.viewWithTag(4000) {
        UIView.animate(withDuration: 0.2, animations: {view.alpha = 0.0},
                       completion: {(value: Bool) in
            view.removeFromSuperview()
        })
    }
    //})
}

public var screenWidth:CGFloat { get { return UIScreen.main.bounds.size.width } }
public var screenHeight:CGFloat { get { return UIScreen.main.bounds.size.height } }
public var isIpad: Bool { get { return UIScreen.main.traitCollection.horizontalSizeClass == .regular } }
public var deviceID:String { get { return (UIDevice.current.identifierForVendor?.uuidString) ?? "" } }
public let window = UIApplication.shared.keyWindow
public var iPhoneFactorX: CGFloat = screenWidth/360
public var placeHolderImage = "details_noimgBig"

public func mainQueue(_ closure: @escaping ()->()){
    DispatchQueue.main.async(execute: closure)
}

public func backgroundQueue(_ closure: @escaping ()->()){
    DispatchQueue.global(qos: .background).async {
        closure()
    }
}
