//
//  Currency.swift
//  LOTRConverter
//
//  Created by Mateus Maia on 01/09/2025.
//

import SwiftUI

enum Currency: Double, CaseIterable, Identifiable {
    
    case copperPenny = 6400
    case silverPenny = 64
    case silverPiece = 16
    case goldPenny = 4
    case goldPiece = 1
    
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
