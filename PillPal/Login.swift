//
//  Login.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI

// Sign In screen for users who already registered.
// There is no database, so we don't check the details.
// We just keep the name and email and open the app.
struct LoginView: View {

    @EnvironmentObject var appData: AppData

    @State private var name = ""
    @State private var email = ""

    var body: some View {

        VStack(alignment: .leading, spacing: 20) {

            VStack(alignment: .leading, spacing: 8) {

                Text("Welcome Back")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Sign in to see your medications.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding(.bottom, 8)

            Text("Full Name")
                .font(.subheadline)
                .fontWeight(.semibold)

            TextField("e.g. Sara Ahmad", text: $name)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

            Text("Email")
                .font(.subheadline)
                .fontWeight(.semibold)

            TextField("you@example.com", text: $email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

            Button {

                appData.userName = name
                appData.email = email

                // Skips Registration Complete and goes straight to the tab bar
                withAnimation {
                    appData.isSignedIn = true
                }

            } label: {

                Text("Sign In")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    // Grey until a name is typed
                    .background(name.isEmpty ? Color.gray.opacity(0.4) : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(16)
            }
            .disabled(name.isEmpty)
            .padding(.top, 10)

            Spacer()
        }
        .padding(24)
        .navigationTitle("Sign In")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        LoginView()
            .environmentObject(AppData())
    }
}
