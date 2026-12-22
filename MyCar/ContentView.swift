//
//  ContentView.swift
//  MyCar
//
//  Created by Sanzhar on 19.12.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Garage", systemImage: "car") {
                GarageView()
            }
            Tab("Service", systemImage: "wrench.and.screwdriver.fill") {
                ServiceView()
            }
            Tab("Fuel", systemImage: "fuelpump.fill") {
                FuelView()
            }
            Tab("Reminders", systemImage: "bell.fill") {
                RemindersView()
            }
            Tab("Statistics", systemImage: "chart.bar.fill") {
                StatisticsView()
            }
        }
    }
}

//- Add Vehicle — plus.circle.fill
//- Mileage — gauge.with.dots.needle.67percent
//- Oil Change — drop.fill
//- Tires — tire
//- Brakes — brakesignal
//- Insurance — shield.fill
//- Calendar — calendar
//- Expenses — creditcard.fill

#Preview {
    ContentView()
}
