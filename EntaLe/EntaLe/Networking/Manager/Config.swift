
/*
 here put the statics for all project
 */

enum AppUserType {
    case Teacher
    case Student
}

var currentVersion = 14


// check webSocketNew  !!!!!!!!!!!
public var isLiveEnv = false

struct Config {
    
    static var ProductionURL: String {
        return isLiveEnv ? "http://antalee.online" : "http://antalee.online"
    }
    
    static var BASEURL: String {
        return "\(ProductionURL)/api/"
    }
    
    
    static let API_TOKEN: String = "Bearer "
}
