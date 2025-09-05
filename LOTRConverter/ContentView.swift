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
    
    let currencyTip = CurrencyTip()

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
                    VStack {
                        HStack {
                            Image(startingCurrency.info.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 33)
                            Text(startingCurrency.info.description)
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }
                        .popoverTip(currencyTip, arrowEdge: .bottom)

                        TextField("Amount", text: $leftCurencyAmount)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .focused($leftTyping)
                    }
                    .padding()

                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)

                    VStack {
                        HStack {
                            Image(convertedCurrency.info.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 33)
                            Text(convertedCurrency.info.description)
                                .font(.headline)
                                .foregroundStyle(Color.white)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }

                        TextField("Amount", text: $rightCurrencyAmount)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .multilineTextAlignment(.trailing)
                            .focused($rightTyping)
                    }
                    .padding()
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
        }
        .onChange(of: convertedCurrency) {
            rightCurrencyAmount = startingCurrency.convert(
                leftCurencyAmount,
                to: convertedCurrency
            )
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
    }
}

#Preview {
    ContentView()
}
