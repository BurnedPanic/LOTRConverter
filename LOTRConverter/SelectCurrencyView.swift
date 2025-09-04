//
//  SelectCurrencyView.swift
//  LOTRConverter
//
//  Created by Mateus Maia on 30/08/2025.
//

import SwiftUI

struct SelectCurrencyView: View {

    @Environment(\.dismiss) var dismiss
    @Binding var startingCurrency: Currency
    @Binding var convertedCurrency: Currency

    var body: some View {

        ZStack {
            Image(.parchment)
                .resizable()
                .ignoresSafeArea(.all)
                .background(.brown)

            VStack {
                Text("Select the currency you are starting with:")
                    .bold()

                IconGridView(selectedCurrency: $startingCurrency)

                Text("Select the currency you would like to convert to:")
                    .bold()
                    .padding(.top)
                
                IconGridView(selectedCurrency: $convertedCurrency)

                Button("Done") {
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)

            }
            .padding()
            .multilineTextAlignment(.center)

        }
        .foregroundStyle(.black)

    }
}

#Preview {
    @Previewable @State var startingCurrency: Currency = .copperPenny
    @Previewable @State var convertedCurrency: Currency = .goldPenny
    
    SelectCurrencyView(startingCurrency: $startingCurrency, convertedCurrency: $convertedCurrency)
}
