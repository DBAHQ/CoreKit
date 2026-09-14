//
//  CurrencyInfoProviding.swift
//  CoreKit
//

import Foundation

/// Справочник валют: сколько знаков после запятой показывать и какой символ
/// использовать. Реализуется в приложении — у каждого свой набор валют,
/// пакет их не знает.
public protocol CurrencyInfoProviding: AnyObject {

    /// Минимальное число знаков после запятой для валюты.
    func minimumFractionDigits(for code: String?) -> Int

    /// Максимальное число знаков после запятой для валюты.
    func maximumFractionDigits(for code: String?) -> Int

    /// Символ валюты, если известен.
    func symbol(for code: String?) -> String?
}
