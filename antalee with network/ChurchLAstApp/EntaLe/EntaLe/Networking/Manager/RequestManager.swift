//
//  RequestManager.swift
//  CellsApp
//
//  Created by Mina Thabet on 20/11/2022.
//
//
//
//import Foundation
//import Moya
//
//// MARK: - Error
//enum TKError: Int, Error {
//    case unAuthorized = 401
//    case badRequest = 400
//    case forbidden = 403
//    case notFound = 404
//    case apiError = 500
//    case notHandleStatusCode = 0
//}
//
//extension TKError {
//    func getErrorMessage() -> String? {
//        switch self {
//        case .unAuthorized:
//            return localizedSitringFor(key: "Unauthorized")
//        case .notFound:
//           return localizedSitringFor(key: "unknownError")
//        case .badRequest:
//            return localizedSitringFor(key: "badRequst")
//        case .apiError:
//            return localizedSitringFor(key: "unknownError")
//        case .notHandleStatusCode:
//            return localizedSitringFor(key: "unknownError")
//        case .forbidden:
//            return localizedSitringFor(key: "unknownError")
//        }
//    }
//}
//
//class RequestManager {
//    
//    
//    class func beginRequest<T: Codable, ProvidertType: TargetType>(withTarget target: ProvidertType,
//                                                                   responseModel model: T.Type,
//                                                                   andHandler handler: @escaping (T?,String?) -> ()) {
//        let loggerConfig = NetworkLoggerPlugin.Configuration(logOptions: .verbose)
//        let networkLogger = NetworkLoggerPlugin(configuration: loggerConfig)
//        let provider = MoyaProvider<ProvidertType>(plugins: [networkLogger])
//        provider.request(target) { (result) in
//           
//            switch result {
//            case let .success(response):
//                if response.statusCode == 200 {
//                    do {
//                        let model = try JSONDecoder().decode(T.self, from: response.data)
//                        print("💃Response: \(model)💃")
//                        handler(model, nil)
//                    }catch let error{
//                        print("🙆‍♂️ \(error) 🙆‍♂️")
//                        handler(nil, localizedSitringFor(key: "unknownError"))
//                    }
//                }else {
//                    if let reason = TKError(rawValue: response.statusCode) {
//                        handler(nil, reason.getErrorMessage())
//                    }else {
//                        handler(nil, TKError.notHandleStatusCode.getErrorMessage())
//                    }
//                }
//            case let .failure(error):
//                print("🙆‍♂️ \(error.localizedDescription) 🙆‍♂️")
//                handler(nil, localizedSitringFor(key: "unknownError"))
//            }
//        }
//    }
//    
//    
//    
//    
//    
//    
//    class func beginRequestString<ProvidertType: TargetType>(withTarget target: ProvidertType,
//                                                                   andHandler handler: @escaping (Result<String, Error>)->()) {
//        let loggerConfig = NetworkLoggerPlugin.Configuration(logOptions: .verbose)
//        let networkLogger = NetworkLoggerPlugin(configuration: loggerConfig)
//        let provider = MoyaProvider<ProvidertType>(plugins: [networkLogger])
//        provider.request(target) { (result) in
//            switch result {
//            case let .success(response):
//                if response.statusCode == 200 {
//                    do {
//                        let model = try response.mapString()
//                        handler(.success(model))
//                    }catch let error{
//                        handler(.failure(error))
//                    }
//                }else {
//                    if let reason = TKError(rawValue: response.statusCode) {
//                        handler(.failure(reason))
//                    }else {
//                        handler(.failure(TKError.notHandleStatusCode))
//                    }
//                }
//            case let .failure(error):
//                handler(.failure(error))
//            }
//        }
//    }
//    
//    class func beginRequestData<ProvidertType: TargetType>(withTarget target: ProvidertType,
//                                                                   andHandler handler: @escaping (Result<Data, Error>)->()) {
//        let loggerConfig = NetworkLoggerPlugin.Configuration(logOptions: .verbose)
//        let networkLogger = NetworkLoggerPlugin(configuration: loggerConfig)
//        let provider = MoyaProvider<ProvidertType>(plugins: [networkLogger])
//        provider.request(target) { (result) in
//            switch result {
//            case let .success(response):
//                if response.statusCode == 200 {
//                    handler(.success(response.data))
//                }else {
//                    if let reason = TKError(rawValue: response.statusCode) {
//                        handler(.failure(reason))
//                    }else {
//                        handler(.failure(TKError.notHandleStatusCode))
//                    }
//                }
//            case let .failure(error):
//                handler(.failure(error))
//            }
//        }
//    }
//}
//
//
