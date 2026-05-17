//
//  CoinManager.swift
//  ByteCoin
//
//  Created by Angela Yu on 11/09/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import Foundation

protocol CoinManagerDelegate {
    func didUpdateCoin(price:String)
    func didFailWithError(error: Error)
}

struct CoinManager {
    
    let baseURL = "https://pro-api.coinmarketcap.com/v3/cryptocurrency/quotes/latest"
    let apiKey = "42ffca280856403c8c41f3349b9e7fd6"
    
    let currencyArray = ["AUD", "BRL","CAD","CNY","EUR","GBP","HKD","IDR","ILS","INR","JPY","MXN","NOK","NZD","PLN","RON","RUB","SEK","SGD","USD","ZAR"]
    
    var delegate: CoinManagerDelegate?

    func getCoinPrice(for currency: String) async {
        let url = URL(string: baseURL)!
        
        var components = URLComponents(url: url, resolvingAgainstBaseURL: true)!
        components.queryItems = [
//            URLQueryItem(name: "symbol", value: "BTC"),
            URLQueryItem(name: "id", value: "1"),
            URLQueryItem(name: "convert", value: currency)
        ]
        
        var request = URLRequest(url: components.url!)
        request.httpMethod = "GET"
        request.timeoutInterval = 10
        request.allHTTPHeaderFields = [
            "X-CMC_PRO_API_KEY": apiKey,
            "Accept": "application/json"
        ]
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
//            print(String(decoding: data, as: UTF8.self))
            if let price = self.parseJSON(data) {
                let formattedPrice = String(format: "%.2f", price)
                delegate?.didUpdateCoin(price: formattedPrice)
            }
        } catch {
            self.delegate?.didFailWithError(error: error)
            print("Request failed: \(error)")
        }
    }
    
    func parseJSON(_ coinData: Data) -> Double? {
        let decoder = JSONDecoder()
        do {
            let decodedData = try decoder.decode(CoinData.self, from: coinData)
            let price = decodedData.data[0].quote[0].price
            
            return price
        } catch {
            self.delegate?.didFailWithError(error: error)
            return nil
        }
    }
}


