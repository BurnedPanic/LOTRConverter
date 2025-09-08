//
//  Currency.swift
//  LOTRConverter
//
//  Created by Mateus Maia on 01/09/2025.
//

import SwiftUI

enum Currency: Double, CaseIterable, Identifiable {
    
    case copperPenny = 640000
    case silverPenny = 6400
    case silverPiece = 1600
    case goldPenny = 400
    case goldPiece = 100
    case goldBar = 1
    
    var id: Currency {
        self
    }
    
    var info: (image: ImageResource, description: String) {
        switch self {
        case .copperPenny:
            return (.copperpenny, "Copper Penny")
        case .silverPenny:
            return (.silverpenny, "Silver Penny")
        case .silverPiece:
            return (.silverpiece, "Silver Piece")
        case .goldPenny:
            return (.goldpenny, "Gold Penny")
        case .goldPiece:
            return (.goldpiece, "Gold Piece")
        case .goldBar:
            return (.goldbar, "Gold Bar")
        }
    }
    
    func convert(_ amountString: String, to currencyToConvert: Currency) -> String {
        guard let amount = Double(amountString) else {
            return ""
        }
        
        let result = amount * (currencyToConvert.rawValue / self.rawValue)
        
        return String(format: "%.2f", result)
    }
    
}
