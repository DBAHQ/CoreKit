//
//  APIResponse.swift
//  CoreKit
//
//  Конверт ответа бекенда. Одинаков во всех приложениях.
//

import Foundation

public struct APIResponse<T: Codable>: Codable {

    public var data: T?
    public var error: APIError?
    public var pagination: APIPagination?
}

public struct APIError: Codable {

    public var code: Int?
    public var message: String?
}

public struct APIPagination: Codable {

    public var totalElements: Int?
    public var totalPages: Int?
}
