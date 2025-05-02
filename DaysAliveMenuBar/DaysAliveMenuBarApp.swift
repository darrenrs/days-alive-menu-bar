//
//  DaysAliveMenuBarApp.swift
//  DaysAliveMenuBar
//
//  Created by Darren Skidmore on 4/26/25.
//

import SwiftUI

@main
struct DaysAliveMenuBarApp: App {
    @AppStorage("dob") private var dateOfBirth: Double = Date().timeIntervalSince1970
    @StateObject private var timeManager = AppTimeManager()
    
    var daysAlive: Int {
        getDaysAlive(dateOfBirth: Date(timeIntervalSince1970: dateOfBirth), now: timeManager.now)
    }
    
    var body: some Scene {
        MenuBarExtra {
            ContentView()
                .environmentObject(timeManager)
                .overlay(alignment: .topTrailing) {
                    Button(
                        "Quit",
                        systemImage: "xmark.circle.fill"
                    ) {
                        NSApp.terminate(nil)
                    }
                    .labelStyle(.iconOnly)
                    .buttonStyle(.plain)
                    .padding(6)
                }
                .frame(width: 280, height: 120)
        } label: {
            HStack(spacing: 4) {
                Image(systemName: "birthday.cake")
                Text("\(daysAlive)")
            }
        }
        .menuBarExtraStyle(.window)
    }
}
