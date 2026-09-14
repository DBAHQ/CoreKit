//
//  TimeFormatter.swift
//  CoreKit
//
//  Created by Алина Класс on 27.05.2025.
//

import Foundation

public class TimeFormatter {
    
    public static func format(minutes: Int) -> String {
        let formatter = DateComponentsFormatter()
        formatter.unitsStyle = .short
        formatter.collapsesLargestUnit = false
        formatter.includesTimeRemainingPhrase = false
        formatter.includesApproximationPhrase = false
        formatter.zeroFormattingBehavior = .dropAll
        
        let localeIdentifier = UserDefaults.standard.stringArray(forKey: "AppleLanguages")?[0] ?? "en"
        let locale = Locale(identifier: localeIdentifier)
        
        var calendar = Calendar.current
        calendar.locale = locale
        formatter.calendar = calendar
        
        let timeInterval: TimeInterval
        
        if minutes < 60 {
            // До часа - показываем в минутах
            formatter.allowedUnits = [.minute]
            formatter.maximumUnitCount = 1
            timeInterval = TimeInterval(minutes * 60)
        } else if minutes < 1440 {
            // От часа до суток - показываем в часах
            formatter.allowedUnits = [.hour]
            formatter.maximumUnitCount = 1
            let hours = minutes / 60 // целочисленное деление для округления вниз
            timeInterval = TimeInterval(hours * 3600) // переводим часы в секунды
        } else {
            // От суток - показываем в днях
            formatter.allowedUnits = [.day]
            formatter.maximumUnitCount = 1
            let days = minutes / 1440 // целочисленное деление для округления вниз
            timeInterval = TimeInterval(days * 86400) // переводим дни в секунды
        }
        
        return formatter.string(from: timeInterval) ?? "\(minutes)m"
    }
    
    
    public static func shouldShowTimer(minutes: Int) -> Bool {
        return minutes < 60 // показываем таймер только если меньше часа
    }
    
    // Рассчитывает время окончания пула
    public static func getPoolEndTime(createDate: Int64?, depositTerm: Int?) -> Date? {
        guard let createDate = createDate, let depositTerm = depositTerm else { return nil }
        
        let createTimeInterval = TimeInterval(createDate / 1000) // конвертируем из миллисекунд в секунды
        let createDateTime = Date(timeIntervalSince1970: createTimeInterval)
        let depositTermSeconds = TimeInterval(depositTerm * 60) // конвертируем минуты в секунды
        
        return createDateTime.addingTimeInterval(depositTermSeconds)
    }
    
    // Рассчитывает оставшееся время до окончания пула в минутах
    public static func getRemainingMinutes(createDate: Int64?, depositTerm: Int?) -> Int {
        guard let endTime = getPoolEndTime(createDate: createDate, depositTerm: depositTerm) else {
            return depositTerm ?? 0
        }
        
        let now = Date()
        let remainingSeconds = max(0, Int(endTime.timeIntervalSince(now)))
        return remainingSeconds / 60
    }
    
    // Для депозитов - используем nextCollectTime
    public static func getDepositRemainingMinutes(nextCollectTime: Int64?) -> Int {
        guard let nextCollectTime = nextCollectTime else { return 0 }
        
        let nowMillis = Int64(Date().timeIntervalSince1970 * 1000)
        let remainingMilliseconds = max(0, nextCollectTime - nowMillis)
        
        // Округляем вверх, чтобы 59 секунд считались как 1 минута
        return Int(ceil(Double(remainingMilliseconds) / 1000.0 / 60.0))
    }
}

