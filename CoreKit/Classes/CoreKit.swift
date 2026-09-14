//
//  CoreKit.swift
//  CoreKit
//

import Foundation

/// Пространство имён и точка настройки пакета.
public enum CoreKit {

    /// Версия пакета. Совпадает с версией в podspec.
    public static let version = "0.1.0"

    private static var storedCurrency: CurrencyInfoProviding?
    private static var storedLocalization: LocalizationProviding?
    private static var storedAPI: APIEnvironment?

    /// Вызывается один раз при старте приложения, до первого форматирования
    /// и до первого сетевого запроса.
    public static func configure(currency: CurrencyInfoProviding,
                                 localization: LocalizationProviding,
                                 api: APIEnvironment) {
        storedCurrency = currency
        storedLocalization = localization
        storedAPI = api
    }

    /// Окружение бекенда.
    static var api: APIEnvironment {
        guard let storedAPI else {
            preconditionFailure(
                "CoreKit не настроен. Вызовите CoreKit.configure(currency:localization:api:) "
                + "в didFinishLaunchingWithOptions до первого сетевого запроса."
            )
        }
        return storedAPI
    }

    /// Справочник валют. Обращение до `configure` — ошибка настройки, а не
    /// ситуация времени выполнения, поэтому падаем с внятным текстом.
    static var currency: CurrencyInfoProviding {
        guard let storedCurrency else {
            preconditionFailure(
                "CoreKit не настроен. Вызовите CoreKit.configure(currency:) "
                + "в didFinishLaunchingWithOptions до первого форматирования сумм."
            )
        }
        return storedCurrency
    }

    /// Источник переводов.
    static var localization: LocalizationProviding {
        guard let storedLocalization else {
            preconditionFailure(
                "CoreKit не настроен. Вызовите CoreKit.configure(currency:localization:) "
                + "в didFinishLaunchingWithOptions до первого форматирования."
            )
        }
        return storedLocalization
    }

    /// Перевод с подстановкой аргументов. Формат `%s` из Lokalise приводится
    /// к принятому в Foundation `%@`.
    static func localized(_ key: String, _ arguments: [CVarArg] = []) -> String {
        let text = localization.localized(key)
        guard !arguments.isEmpty else { return text }
        return String(format: text.replacingOccurrences(of: "%s", with: "%@"), arguments: arguments)
    }
}
