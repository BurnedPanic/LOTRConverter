//
//  SelectCurrencyIconView.swift
//  LOTRConverter
//
//  Created by Mateus Maia on 06/09/2025.
//

import SwiftUI
import TipKit

struct SelectCurrencyIconView: View {
    
    @Binding var currency: Currency
    @Binding var currencyAmount: String
    @Binding var showSelectCurrency: Bool
    @Binding var currencyTip: CurrencyTip

    @FocusState.Binding var isTyping: Bool
        
    var body: some View {
        VStack {
            HStack {
                Image(currency.info.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 33)
                Text(currency.info.description)
                    .font(.headline)
                    .foregroundStyle(.white)
            }
            .padding(.bottom, -5)
            .onTapGesture {
                showSelectCurrency.toggle()
                currencyTip.invalidate(reason: .actionPerformed)
            }
            
            TextField("Amount", text: $currencyAmount)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .focused($isTyping)
        }
        .padding()
        
    }
}

#Preview {
    @Previewable @State var currency: Currency = .copperPenny
    @Previewable @State var currencyAmount = ""
    @Previewable @State var showSelectCurrency = false
    @Previewable @State var currencyTip = CurrencyTip()
    @Previewable @FocusState var isTyping
    
    SelectCurrencyIconView(currency: $currency, currencyAmount: $currencyAmount, showSelectCurrency: $showSelectCurrency, currencyTip: $currencyTip, isTyping: $isTyping)
        .background(.black)
}
