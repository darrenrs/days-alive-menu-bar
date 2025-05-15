//
//  DaysAliveUtils.swift
//  DaysAliveMenuBar
//
//  Created by Darren Skidmore on 4/26/25.
//

import Foundation

struct DateComponentsBreakdown {
    let years: Int
    let months: Int
    let days: Int
}

func getDaysAlive(dateOfBirth: Date, now: Date = Date()) -> Int {
    let calendar = Calendar.current
    let birthdayDateBase = calendar.startOfDay(for: dateOfBirth)
    let todayDateBase = calendar.startOfDay(for: now)
    let components = calendar.dateComponents([.day], from: birthdayDateBase, to: todayDateBase)
    
    return (components.day ?? -1) + 1
}

func getDaysAliveComponents(dateOfBirth: Date, now: Date = Date()) -> DateComponentsBreakdown {
    let calendar = Calendar.current
    let birthdayDateBase = calendar.startOfDay(for: dateOfBirth)
    let todayDateBase = calendar.startOfDay(for: now)
    let components = calendar.dateComponents([.year, .month, .day], from: birthdayDateBase, to: todayDateBase)

    return DateComponentsBreakdown(
        years: components.year ?? 0,
        months: components.month ?? 0,
        days: components.day ?? 0
    )
}

func getSecondsAlive(dateOfBirth: Date, now: Date = Date()) -> Int {
    let calendar = Calendar.current
    let components = calendar.dateComponents([.second], from: dateOfBirth, to: now)
    
    return components.second ?? 0
}
