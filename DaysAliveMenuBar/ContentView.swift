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
        VStack(alignment: .center, spacing: 3) {
            Text("Days Alive")
                .font(.system(size: 24))
                .padding(.bottom, 6)
            
            Text("You've been alive for ")
            + Text("\(getDaysAlive(dateOfBirth: Date(timeIntervalSince1970: dateOfBirth), now: timeManager.now))").font(.system(size: 11, weight: .bold, design: .monospaced))
            + Text(" days")
            
            let components = getDaysAliveComponents(dateOfBirth: Date(timeIntervalSince1970: dateOfBirth), now: timeManager.now)

            let yearsText = Text("\(components.years)").font(.system(size: 11, weight: .bold, design: .monospaced))
                + Text(" year" + (components.years == 1 ? "" : "s") + ", ")
            let monthsText = Text("\(components.months)").font(.system(size: 11, weight: .bold, design: .monospaced))
                + Text(" month" + (components.months == 1 ? "" : "s") + ", ")
            let daysText = Text("\(components.days)").font(.system(size: 11, weight: .bold, design: .monospaced))
                + Text(" day" + (components.days == 1 ? "" : "s"))
            
            Text("or ") + yearsText + monthsText + daysText
            
            Text("or ")
            + Text("\(getSecondsAlive(dateOfBirth: Date(timeIntervalSince1970: dateOfBirth), now: timeManager.now))").font(.system(size: 11, weight: .bold, design: .monospaced))
            + Text(" seconds")
            
            Divider()
                .padding(5)
            
            DatePicker("Date of Birth", selection: Binding(
                get: { Date(timeIntervalSince1970: dateOfBirth) },
                set: { dateOfBirth = floor($0.timeIntervalSince1970 / 60) * 60  }
            ), displayedComponents: [.hourAndMinute, .date])
            .datePickerStyle(.compact)
        }
        .multilineTextAlignment(.center)
        .padding()
        .onAppear {
            timeManager.updateNow()
            timeManager.updateInterval = 1
        }
        .onDisappear {
            timeManager.updateInterval = 60
        }
    }
}

#Preview {
    ContentView()
}
