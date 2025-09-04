//
//  ExchangeRateView.swift
//  LOTRConverter
//
//  Created by Mateus Maia on 29/08/2025.
//

import SwiftUI

struct ExchangeRateView: View {
    
    let imageLeft: ImageResource
    let imageRight: ImageResource
    let text: String
    
    var body: some View {
        HStack {
            Image(imageLeft)
                .resizable()
                .scaledToFit()
                .frame(height: 33)
            
            Text(text)
            
            Image(imageRight)
                .resizable()
                .scaledToFit()
                .frame(height: 33)
        }
    }
}

#Preview {
    ExchangeRateView(imageLeft: .goldpiece,
                     imageRight: .goldpenny,
                     text: "1 Gold Piece = 4 Gold Pennies")
}
