//
//  IconGridView.swift
//  LOTRConverter
//
//  Created by Mateus Maia on 30/08/2025.
//

import SwiftUI

struct IconGridView: View {

    @Binding var selectedCurrency: Currency

    var body: some View {
        LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]) {
            ForEach(Currency.allCases) { currency in
                if selectedCurrency == currency {
                    CurrencyIconView(
                        currencyImage: currency.info.image,
                        currencyName: currency.info.description
                    )
                    .shadow(color: .black, radius: 10)
                    .overlay {
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(lineWidth: 3)
                            .opacity(0.5)
                    }
                } else {
                    CurrencyIconView(
                        currencyImage: currency.info.image,
                        currencyName: currency.info.description
                    )
                    .onTapGesture {
                        selectedCurrency = currency
                    }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var selectedCurrency: Currency = .copperPenny
    
    IconGridView(selectedCurrency: $selectedCurrency)
}
