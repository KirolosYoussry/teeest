//
//  CommonHelper.swift
//  SalonAndAssistant
//
//  Created by AhmedAbuelmagd on 27/08/2023.
//

import UIKit

let appDelegate = UIApplication.shared.delegate as! AppDelegate



func isValidEmail(email: String) -> Bool {
    let emailFormat = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
    let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailFormat)
    return emailPredicate.evaluate(with: email)
}
func isValidMobileNumber(_ mobileNumber: String) -> Bool {
    let mobileNumberRegex = "^[0-9+]{0,1}+[0-9]{7,}$" // Changed {7,16} to {7,}

    let mobileNumberPredicate = NSPredicate(format: "SELF MATCHES %@", mobileNumberRegex)
    return mobileNumberPredicate.evaluate(with: mobileNumber)
}
func isValidName(_ name: String) -> Bool {
    let nameRegex = ".*\\d{3,}.*"
    let namePredicate = NSPredicate(format: "SELF MATCHES %@", nameRegex)
    return namePredicate.evaluate(with: name)
}
func isValidMobileOrEmail(_ input: String) -> Bool {
    let emailRegex = "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
    let mobileNumberRegex = "^\\d{11}$"
    
    let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
    let mobileNumberPredicate = NSPredicate(format: "SELF MATCHES %@", mobileNumberRegex)
    
    return emailPredicate.evaluate(with: input) || mobileNumberPredicate.evaluate(with: input)
}
func isValidPassword(_ password: String) -> Bool {
    let passwordRegex = "^(?=.*[0-9])(?=.*[A-Z])(?=.*[a-z]).{7,}$" // Changed {8,} to {7,}
    let passwordPredicate = NSPredicate(format: "SELF MATCHES %@", passwordRegex)
    return passwordPredicate.evaluate(with: password)
}


extension UICollectionViewFlowLayout{
    
    open override var flipsHorizontallyInOppositeLayoutDirection: Bool {
        if UIApplication.isRTL() {
            return true
        }
        return false
    }
}

func decodeBase64String(base64String: String) -> String? {
    if let data = Data(base64Encoded: base64String) {
        return String(data: data, encoding: .utf8)
    }
    return nil
}

func isLessThanSevenDays(timestamp1: TimeInterval, timestamp2: TimeInterval) -> Bool {
    let difference = abs(timestamp2 - timestamp1)
    let sevenDaysInSeconds: TimeInterval = 7 * 24 * 60 * 60
    
    let days = Int(difference) / (24 * 60 * 60)
    let hours = (Int(difference) % (24 * 60 * 60)) / (60 * 60)
    let minutes = (Int(difference) % (60 * 60)) / 60
    let seconds = Int(difference) % 60
    
    print("\(days) days : \(hours) hours : \(minutes) minutes : \(seconds) seconds")
    
    return difference < sevenDaysInSeconds
}
