//
//  PrintShopApp.swift
//  PrintShop
//
//  Created by Miguel Hernandez on 12/30/25.
//

import SwiftUI

@main
struct PrintShopApp: App {
    @AppStorage("IsLoggedIn") var isLoggedIn: Bool = false
    var body: some Scene {
        WindowGroup {
            if !isLoggedIn {
                NavigationView {
                    LoginView()
                }
            } else {
                ContentView()
            }
        }
        
    }
}
