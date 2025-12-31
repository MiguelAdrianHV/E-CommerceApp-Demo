//
//  ProfileView.swift
//  PrintShop
//
//  Created by Miguel Hernandez on 12/31/25.
//


import SwiftUI

struct UserProfile: Identifiable, Equatable {
    let id = UUID()
    var username: String
    var firstName: String
    var lastName: String
    var email: String
    var avatarSystemImageName: String = "person.circle.fill" // default SF Symbol
}

struct ProfileView: View {
    let profile: UserProfile
    @AppStorage("IsLoggedIn") var isLoggedIn: Bool = true

    var body: some View {
        VStack(spacing: 24) {
            // Profile Icon
            Image(systemName: profile.avatarSystemImageName)
                .resizable()
                .scaledToFit()
                .frame(width: 96, height: 96)
                .foregroundStyle(.tint)
                .accessibilityLabel("Profile icon")

            // Text fields (read-only display)
            VStack(alignment: .leading, spacing: 12) {
                LabeledRow(title: "Username", value: profile.username)
                LabeledRow(title: "Name", value: profile.firstName)
                LabeledRow(title: "Last Name", value: profile.lastName)
                LabeledRow(title: "Email", value: profile.email)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Spacer()

            // Log Off Button
            
            Button(action: {
                logOff()
            }, label: {
                Label("Log Off", systemImage: "rectangle.portrait.and.arrow.right")
            })
            .frame(width: 300, height: 50)
            .cornerRadius(10)
            
        }
        .padding()
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
    }
    
    func logOff() {
        isLoggedIn.toggle()
    }
}

private struct LabeledRow: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.body)
                .foregroundStyle(.primary)
                .accessibilityLabel("\(title): \(value)")
            Divider()
        }
    }
}

// Preview
struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ProfileView(
                profile: UserProfile(
                    username: "mhernandez",
                    firstName: "Miguel",
                    lastName: "Hernandez",
                    email: "miguel@example.com"
                )
            )
        }
        }
    }


