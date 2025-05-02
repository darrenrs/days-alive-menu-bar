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
    
    init() {
        Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in
            self.now = Date()
        }
    }
}
