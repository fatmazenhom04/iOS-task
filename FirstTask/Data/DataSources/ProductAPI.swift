//
//  ProductAPI.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//

import Moya
import Foundation
internal import Alamofire

enum ProductAPI: TargetType {
    case list(limit: Int, skip: Int)
    case detail(id: Int)
    case search(query: String)

    var baseURL: URL { APIConstants.baseURL }

    var path: String {
        switch self {
        case .list: return APIConstants.Endpoints.products
        case .detail(let id): return APIConstants.Endpoints.product(id: id)
        case .search: return APIConstants.Endpoints.search
        }
    }

    var method: Moya.Method { .get }
    var task: Task {
        switch self {
        case .list(let limit,let skip):
            return .requestParameters(
                parameters: ["limit": limit, "skip":skip],
                encoding: URLEncoding.queryString
            )
        case .detail:
            return .requestPlain
        case .search(let query):
            return .requestParameters(
                parameters: ["q": query],
                encoding: URLEncoding.queryString
            )
        }
    }
    var headers: [String: String]? { return [ "Accept": "application/json"] }
    var validationType: ValidationType { .successCodes }
    //    var sampleData: Data {
    //            return Data()
    //        }
}
