//
//  AppError.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import Foundation

enum AppError: Error, Equatable,LocalizedError {
    var errorDescription: String? { message }
    case noConnection
    case server(statusCode: Int)
    case decoding
    case emptyResponse
    case unknown

    var message: String {
        switch self {
        case .noConnection:
            return "No internet connection. Please check your network and try again."
        case .server(let statusCode):
            return "\(statusCode): server error please try again later"
        case .decoding:
            return "error decoding response"
        case .emptyResponse:
            return "no results"
        case .unknown:
            return "Fatal error"
        }
    }
}
