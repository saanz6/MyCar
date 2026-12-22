//
//  GarageView.swift
//  MyCar
//
//  Created by Sanzhar on 19.12.2026.
//

import SwiftUI

struct GarageView: View {
    @State private var totalMileage: Int = 100
    private var periods = ["3 months", "6 months", "1 year"]
    @State private var selectedPeriod = "3 months"
    @State private var fuelLiters: Double = 80
    @State private var monthlyExpenses: Double = 1000
    var body: some View {
        ScrollView {
            VStack(spacing: 15) {
                
                VehicleHeader(totalMileage: $totalMileage, carBrand: "Mercedes-Benz", modelOfCar: "S-class", imageOfCar: "mercedesSClass")
                
                VStack {
                    Text("Next Service in 200 km")
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.vertical, 15)
                .background(Color(#colorLiteral(red: 0, green: 0.4449770153, blue: 0.7043014765, alpha: 1)))
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal, 15)
                
                HStack(spacing: 8) {
                    Text("Overview")
                        .font(.system(size: 16, weight: .semibold))
                    
                    Spacer(minLength: 5)
                    
                    HStack(spacing: 2) {
                        ForEach(periods, id: \.self) { period in
                            Button {
                                selectedPeriod = period
                            } label: {
                                Text(period)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(selectedPeriod == period ? .white : .black)
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 8)
                                    .background {
                                        if selectedPeriod == period {
                                            RoundedRectangle(cornerRadius: 9)
                                                .fill(.blue)
                                        }
                                    }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(4)
                    .background(Color.white.opacity(0.7))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color(.systemGray5))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal, 15)
                
                HStack() {
                    DashboardCard(title: "Fuel", value: String(format: "%.0f", fuelLiters), subtitle: "Total of fuel")
                    
                    DashboardCard(title: "Expenses", value: monthlyExpenses.formatted(.currency(code: "KZT")), subtitle: "Total of month")
                    
                } .padding(.horizontal, 15)
                
            }
        }
    }
}

#Preview {
    GarageView()
}
