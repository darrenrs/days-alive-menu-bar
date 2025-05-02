//
//  DaysAliveUtils.swift
//  DaysAliveMenuBar
//
//  Created by Darren Skidmore on 4/26/25.
//

import Foundation

func getDaysAlive(dateOfBirth: Date, now: Date = Date()) -> Int {
    let calendar = Calendar.current
    let birthdayDateBase = calendar.startOfDay(for: dateOfBirth)
    let todayDateBase = calendar.startOfDay(for: now)
    let components = calendar.dateComponents([.day], from: birthdayDateBase, to: todayDateBase)
    
    return components.day ?? 0
}

func getDaysAliveString(dateOfBirth: Date, now: Date = Date()) -> String {
    let calendar = Calendar.current
    let birthdayDateBase = calendar.startOfDay(for: dateOfBirth)
    let todayDateBase = calendar.startOfDay(for: now)
    let components = calendar.dateComponents([.year, .month, .day], from: birthdayDateBase, to: todayDateBase)
    
    return "\(components.year ?? 0) years, \(components.month ?? 0) months, \(components.day ?? 0) days"
}
