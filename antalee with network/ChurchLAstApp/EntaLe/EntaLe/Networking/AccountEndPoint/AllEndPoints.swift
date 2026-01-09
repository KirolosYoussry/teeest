//
//  AccountApi.swift
//  CellsApp
//
//  Created by Mina Thabet on 20/11/2022.
//

import Foundation

enum AllEndPoints: String, CaseIterable {
    case LOGIN = "User/login"
    case POST_API = "Post"
    case Register = "User/register"
    case GetUserPoint = "Attendance/GetUserPoints"
    case user_profile =  "User/profile"
    case updateProfile = "User/UpdateProfile"
    case change_pass = "User/updatePassword"
    case AddPost = "Post?"
}

