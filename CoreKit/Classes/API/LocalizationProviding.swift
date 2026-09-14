//
//  LocalizationProviding.swift
//  CoreKit
//

import Foundation

/// Источник переводов. Реализуется в приложении — у каждого свой механизм
/// (Lokalise плюс локальные .lproj), пакет в него не лезет.
public protocol LocalizationProviding: AnyObject {

    /// Перевод по ключу. Если перевода нет — вернуть сам ключ.
    func localized(_ key: String) -> String
}
