//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Mateus Maia on 24/08/2025.
//

import SwiftUI
import TipKit

struct ContentView: View {

    @State var showExchangeInfo = false
    @State var showSelectCurrency = false

    @FocusState var leftTyping
    @FocusState var rightTyping

    @State var leftCurencyAmount = ""
    @State var rightCurrencyAmount = ""

    @State var startingCurrency: Currency = .silverPiece
    @State var convertedCurrency: Currency = .goldPiece
    
    @State var currencyTip = CurrencyTip()
    
    var defaults = UserDefaults.standard

    var body: some View {
        ZStack {
            Image(.background)
                .resizable()
                .ignoresSafeArea()

            VStack {
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200.0)

                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)

                HStack {
                    SelectCurrencyIconView(currency: $startingCurrency, currencyAmount: $leftCurencyAmount, showSelectCurrency: $showSelectCurrency, currencyTip: $currencyTip, isTyping: $leftTyping)
                        .popoverTip(currencyTip, arrowEdge: .bottom)

                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)

                    
                    SelectCurrencyIconView(currency: $convertedCurrency, currencyAmount: $rightCurrencyAmount, showSelectCurrency: $showSelectCurrency, currencyTip: $currencyTip, isTyping: $rightTyping)
                    
                }
                .background(Color.black.opacity(0.5))
                .clipShape(.capsule)
                .keyboardType(.decimalPad)

                Spacer()

                HStack {
                    Spacer()

                    Button {
                        showExchangeInfo.toggle()
                        print("show exchange info value: \(showExchangeInfo)")

                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                }

            }
        }
        .task {
            try? Tips.configure()
        }
        .onChange(of: startingCurrency) {
            leftCurencyAmount = convertedCurrency.convert(
                rightCurrencyAmount,
                to: startingCurrency
            )
            defaults.set(startingCurrency.rawValue, forKey: "startingCurrency")
        }
        .onChange(of: convertedCurrency) {
            rightCurrencyAmount = startingCurrency.convert(
                leftCurencyAmount,
                to: convertedCurrency
            )
            defaults.set(convertedCurrency.rawValue, forKey: "convertedCurrency")
        }
        .onChange(of: leftCurencyAmount) {
            if leftTyping {
                rightCurrencyAmount =
                    startingCurrency.convert(
                        leftCurencyAmount,
                        to: convertedCurrency
                    )
            }
        }
        .onChange(of: rightCurrencyAmount) {
            if rightTyping {
                leftCurencyAmount = convertedCurrency.convert(
                    rightCurrencyAmount,
                    to: startingCurrency
                )
            }
        }
        .sheet(isPresented: $showExchangeInfo) {
            ExchangeInfoView()
        }
        .sheet(
            isPresented: $showSelectCurrency,
            content: {
                SelectCurrencyView(
                    startingCurrency: $startingCurrency,
                    convertedCurrency: $convertedCurrency
                )
            }
        )
        .onAppear() {
            startingCurrency = Currency(rawValue: defaults.double(forKey: "startingCurrency")) ?? .silverPiece
            convertedCurrency = Currency(rawValue: defaults.double(forKey: "convertedCurrency")) ?? .goldPiece
        }
        .onTapGesture {
            leftTyping = false
            rightTyping = false
        }
    }
}

#Preview {
    ContentView()
}
