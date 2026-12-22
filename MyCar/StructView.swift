//
//  StructView.swift
//  MyCar
//
//  Created by Sanzhar on 22.12.2026.
//

import SwiftUI

struct DashboardCard: View {
    let title: String
    let value: String
    let subtitle: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.subheadline)
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
            Text(subtitle)
                .font(.caption)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 15)
        .padding(.vertical, 15)
        .background(Color(#colorLiteral(red: 0, green: 0.4449770153, blue: 0.7043014765, alpha: 1)))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        
    }
}

struct VehicleHeader: View {
    @Binding var totalMileage: Int
    let carBrand: String
    let modelOfCar: String
    let imageOfCar: String
    var body: some View {
        
        HStack {
            VStack(alignment: .leading) {
                Text(carBrand)
                    .font(.title)
                    .fontWeight(.bold)
                Text(modelOfCar)
                
                Text("\(totalMileage) km")
                    .font(.largeTitle)
                    .fontDesign(.monospaced)
                    .fontWeight( .bold)
                
                Text("Total mileage")
                    .font(.footnote)
            }
            Image(imageOfCar)
                .resizable()
                .scaledToFill()
                .frame(width: 195, height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 15))
            
        } .padding(.horizontal, 15)
        
    }
}
