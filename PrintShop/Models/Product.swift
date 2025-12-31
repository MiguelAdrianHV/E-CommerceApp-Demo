//
//  Product.swift
//  PrintShop
//
//  Created by Miguel Hernandez on 12/30/25.
//

import Foundation

struct Product: Identifiable {
    var id = UUID()
    var name: String
    var image: String
    var price: Int
    var currencyCode: String
    var description: String
}

var productList = [Product(name: "Shark T-Shirt", image: "tshirt1", price: 1, currencyCode: "USD", description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style."),
                   
                   Product(name: "Deer T-Shirt", image: "tshirt2", price: 1, currencyCode: "USD", description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style."),
                   
                   Product(name: "Cow T-Shirt", image: "tshirt3", price: 1, currencyCode: "USD", description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style."),
                   
                   Product(name: "Chicken T-Shirt", image: "tshirt4", price: 55, currencyCode: "USD", description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style."),
                   
                   Product(name: "Bird T-Shirt", image: "tshirt5", price: 45, currencyCode: "USD", description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style."),
                   
                   Product(name: "Pig T-Shirt", image: "tshirt6", price: 45, currencyCode: "USD", description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style."),
                   
                   Product(name: "Cat T-Shirt", image: "tshirt7", price: 40, currencyCode: "USD", description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style."),
                   
                   Product(name: "Dog T-Shirt", image: "tshirt8", price: 50, currencyCode: "USD", description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style.")]
