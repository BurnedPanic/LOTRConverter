//
//  ExchangeInfo.swift
//  LOTRConverter
//
//  Created by Mateus Maia on 29/08/2025.
//

import SwiftUI

struct ExchangeInfoView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        
        ZStack {
            
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack {
                
                Text("Exchange Rates")
                    .font(.largeTitle)
                    .tracking(3)
                    .padding(.bottom, 50)
                
                Text("Here at the Prancing Pony, we are happy to offer you a place where you can exchange all the known currencies in the entire world except one. We used to take Brandy Bucks, but after finding out that it was a person instead of a piece of paper, we realized it had no value to us. Below is a simple guide to our currency exchange rates:")
                    .font(.title3)
                    .padding()
                
                ExchangeRateView(
                    imageLeft: .goldpiece,
                    imageRight: .goldpenny,
                    text: "1 Gold Piece = 4 Gold Pennies"
                )
                
                ExchangeRateView(
                    imageLeft: .goldpenny,
                    imageRight: .silverpiece,
                    text: "1 Gold Penny = 4 Silver Pieces"
                )
                
                ExchangeRateView(
                    imageLeft: .silverpiece,
                    imageRight: .silverpenny,
                    text: "1 Silver Piece = 4 Silver Pennies"
                )
                
                ExchangeRateView(
                    imageLeft: .silverpenny,
                    imageRight: .copperpenny,
                    text: "1 Silver Penny = 100 Copper Pennies"
                )
                
                Button("Done") {
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
            }
            .foregroundStyle(.black)
            
        }
        
    }
}

#Preview {
    ExchangeInfoView()
}
