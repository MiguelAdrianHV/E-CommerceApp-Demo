//
//  ProductView.swift
//  PrintShop
//
//  Created by Miguel Hernandez on 12/31/25.
//


import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Big image
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.secondarySystemBackground))

                    Image(product.image)
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .accessibilityLabel("\(product.name) image")
                }
                .frame(maxWidth: .infinity)
                .frame(height: 280)

                // Title & price
                VStack(alignment: .leading, spacing: 8) {
                    Text(product.name)
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.primary)

                    Text("\(product.price)$")
                        .font(.title3.weight(.bold))
                        .foregroundStyle(.tint)
                        
                }

                // Description
                if !product.description.isEmpty {
                    Text("Description")
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text(product.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                // Actions
                HStack(spacing: 12) {
                    Button {
                        cartManager.addToCart(product: product)
                    } label: {
                        Label("Add to Cart", systemImage: "cart.badge.plus")
                            .font(.body.bold())
                            .frame(maxWidth: .infinity)
                            .foregroundColor(.black)
                    }
                    .buttonStyle(.borderedProminent)

                    Button {
                        cartManager.addToCart(product: product)
                        cartManager.pay()
                    } label: {
                        Label("Buy Now", systemImage: "creditcard")
                            .font(.body.bold())
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                }
                .accessibilityElement(children: .combine)
            }
            .padding(16)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}


// MARK: - Preview

struct ProductDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ProductDetailView(
                product: Product(
                    name: "Shark T-Shirt",
                    image: "tshirt1",
                    price: 1,
                    currencyCode: "USD",
                    description: "Express your wild side with our stylish animal print T-shirts. Crafted from soft, breathable cotton for all-day comfort, these tees feature bold and vibrant animal-inspired designs that make a statement. Perfect for casual outings, layering, or adding a unique touch to your everyday look. Available in multiple sizes and colors to suit your style."
                )
            )
        }
        .preferredColorScheme(.light)
    }
}
