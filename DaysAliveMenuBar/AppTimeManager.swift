//
//  AppTimeManager.swift
//  DaysAliveMenuBar
//
//  Created by Darren Skidmore on 4/27/25.
//

import Foundation
import Combine

class AppTimeManager: ObservableObject {
    @Published var now: Date = Date()
    private var timer: Timer?
    var updateInterval: TimeInterval = 60 {
        didSet {
            restartTimer()
        }
    }
    
    init() {
        restartTimer()
    }
    
    private func restartTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: updateInterval, repeats: true) { _ in
            self.now = Date()
        }
    }
    
    public func updateNow() {
        self.now = Date()
    }
}
