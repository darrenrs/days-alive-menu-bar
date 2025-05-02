//
//  ContentView.swift
//  DaysAliveMenuBar
//
//  Created by Darren Skidmore on 4/26/25.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("dob") private var dateOfBirth: Double = Date().timeIntervalSince1970
    @EnvironmentObject var timeManager: AppTimeManager
    
    var body: some View {
        VStack(spacing: 10) {
            Text("You've been alive for ") +
            Text("\(getDaysAlive(dateOfBirth: Date(timeIntervalSince1970: dateOfBirth), now: timeManager.now))")
                .bold() +
            Text(" days \nor ") +
            Text(getDaysAliveString(dateOfBirth: Date(timeIntervalSince1970: dateOfBirth), now: timeManager.now))
                .bold()
            Divider()
            DatePicker("Date of Birth", selection: Binding(
                get: { Date(timeIntervalSince1970: dateOfBirth) },
                set: { dateOfBirth = $0.timeIntervalSince1970 }
            ), displayedComponents: .date)
            .datePickerStyle(.compact)
//            Button("Simulate Day Change") {
//                timeManager.now = timeManager.now.addingTimeInterval(172800) // Add time
//            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
