//
//  APIService.swift
//  CoreKit
//
//  Базовый класс сервисов: собирает заголовки и отдаёт хост. Конкретные
//  сервисы приложения наследуются от него и объявляют свои ручки.
//

import UIKit
import SwiftRequestKit

open class APIService {

    // MARK: - Aliases

    public typealias response<T: Codable> = (APIResponse<T>?, Int?, RKError?) -> ()

    // MARK: - Initialization

    public init() {}

    // MARK: - Environment

    private var environment: APIEnvironment { CoreKit.api }

    open var api: String {
        environment.apiHost
    }

    open var authToken: String? {
        environment.authToken
    }

    open var authTokenTournament: String? {
        environment.tournamentToken
    }

    open var isUserLoggedIn: Bool {
        environment.authToken != nil
    }

    open var acceptLanguage: String {
        environment.acceptLanguage
    }

    // MARK: - Headers

    /// Заголовки основной сессии.
    open var authHeader: [String: String] {
        var header = commonHeader
        if let sessionToken = authToken {
            header["Authorization"] = sessionToken
        }
        return header
    }

    /// Заголовки турнирной сессии.
    open var authHeaderTournament: [String: String] {
        var header = commonHeader
        if let sessionToken = authTokenTournament {
            header["Authorization"] = sessionToken
        }
        return header
    }

    /// Общая часть обоих заголовков.
    ///
    /// Страна берётся из региона устройства. Раньше часть приложений
    /// определяла её по SIM через CoreTelephony — от этого отказались:
    /// API устарел, при двух симках отдавал произвольную из них, а сам
    /// регион пользователь задаёт явно в настройках.
    private var commonHeader: [String: String] {
        var header: [String: String] = [:]
        header["timezone"] = Date().toString(format: "Z")
        header["platform"] = "IOS"
        header["osVersion"] = UIDevice.current.systemVersion
        header["country"] = Locale.current.regionCode ?? ""
        if let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String {
            header["appVersion"] = appVersion
        }
        return header
    }
}
