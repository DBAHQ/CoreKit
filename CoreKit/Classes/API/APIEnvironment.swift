//
//  APIEnvironment.swift
//  CoreKit
//

import Foundation

/// Всё, что базовому сетевому слою нужно знать о приложении: куда ходить,
/// чем авторизоваться и на каком языке просить ответ.
public protocol APIEnvironment: AnyObject {

    /// Базовый адрес бекенда, с завершающим слэшем.
    var apiHost: String { get }

    /// Токен основной сессии. `nil` — пользователь не авторизован.
    var authToken: String? { get }

    /// Токен турнирной сессии.
    var tournamentToken: String? { get }

    /// Значение заголовка Accept-Language.
    var acceptLanguage: String { get }
}
