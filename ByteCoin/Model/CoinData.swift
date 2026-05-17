//
//  CoinData.swift
//  ByteCoin
//
//  Created by Ian Goh on 5/16/26.
//  Copyright © 2026 The App Brewery. All rights reserved.
//

import Foundation

struct CoinData: Codable {
    let data: [Coin]
}

struct Coin: Codable {
    let symbol: String
    let quote: [Quote]
}

struct Quote: Codable {
    let price: Double
}
