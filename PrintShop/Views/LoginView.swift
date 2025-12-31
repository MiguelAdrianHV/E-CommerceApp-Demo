//
//  LoginView.swift
//  PrintShop
//
//  Created by Miguel Hernandez on 12/31/25.
//

import SwiftUI

struct LoginView: View {
    @State private var username = ""
    @State private var password = ""
    @State private var wrongUsername = 0
    @State private var wrongPassword = 0
    @AppStorage("IsLoggedIn") var isLoggedIn: Bool = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.white
                    .ignoresSafeArea()
                Circle()
                    .scale(1.7)
                    .foregroundColor(.black.opacity(0.5))
                Circle()
                    .scale(1.5)
                    .foregroundColor(.black)
                
                VStack {
                    Text("Login")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(Color.white)
                        .padding()
                    TextField("Username", text: $username)
                        .padding()
                        .frame(width: 300, height: 50)
                        .background(Color.white.opacity(0.25))
                        .cornerRadius(10)
                        .border(.red, width: CGFloat(wrongUsername))
                    SecureField("Password", text: $password)
                        .padding()
                        .frame(width: 300, height: 50)
                        .background(Color.white.opacity(0.25))
                        .cornerRadius(10)
                        .border(.red, width: CGFloat(wrongPassword))
                        .accessibility(identifier: "password")
                    
                    Button("Login") {
                        authenticateUser(username: username, password: password)
                    }
                    .foregroundColor(.black)
                    .frame(width: 300, height: 50)
                    .background(Color.white)
                    .cornerRadius(10)
                    
                    
                }
            }
        }
        .navigationBarHidden(true)
    }
    
    func authenticateUser(username: String, password: String) {
        if username.lowercased() != "migueladrianhv" {
            wrongUsername = 1
        } else {
            wrongUsername = 0
        }
        
        if password != "1234" {
            wrongPassword = 1
        } else {
            wrongPassword = 0
        }
        
        if wrongUsername == 0 && wrongPassword == 0 {
            isLoggedIn = true
        }
    }
    
}

#Preview {
    LoginView()
}
