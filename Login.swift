//
//  Login.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI
 
struct LoginView: View {
 
    @State private var name = ""
    @State private var email = ""
 
    @State private var navigate = false
 
    var body: some View {
 
        VStack(spacing: 20) {
 
            Text("Welcome Back")
                .font(.largeTitle)
                .bold()
 
            TextField("Name", text: $name)
                .textFieldStyle(.roundedBorder)
 
            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
 
            NavigationLink(
                destination:
                    HomeView(userName: name),
                isActive: $navigate
            ) {
                EmptyView()
            }
 
            Button("Login") {
 
                navigate = true
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(.blue)
            .foregroundColor(.white)
            .cornerRadius(15)
 
            Spacer()
        }
        .padding()
    }
}
