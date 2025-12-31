//
//  ContentView.swift
//  PrintShop
//
//  Created by Miguel Hernandez on 12/30/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var cartManager = CartManager()
    var columns = [GridItem(.adaptive(minimum: 160), spacing: 20)]
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(productList, id: \.id) { product in
                        ProductCard(product: product)
                            .environmentObject(cartManager)
                    }
                }
                .padding()
            }
            .navigationTitle(Text("T-Shirt prints"))
            .toolbar {
                NavigationLink {
                    ProfileView(profile: UserProfile(username: "migueladrianhv", firstName: "Miguel", lastName: "Hernandez", email: "mickejrhv@hotmail.com"))
                } label: {
                    Image(systemName: "person")
                        .padding(.top, 5)
                }
                NavigationLink {
                    CartView()
                        .environmentObject(cartManager)
                } label: {
                    CartButton(numberOfProducts: cartManager.products.count)
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
