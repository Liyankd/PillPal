//
//  RegisterComplete.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI

struct RegistrationCompleteView: View {

    // NEW: used to "pop" the check icon in when the screen appears
    @State private var showIcon = false

    var body: some View {

        VStack(spacing: 24) {

            Spacer()

            // NEW: icon inside a light green circle
            Image(systemName: "person.crop.circle.badge.checkmark")
                .font(.system(size: 70))
                .foregroundColor(.green)
                .frame(width: 150, height: 150)
                .background(Color.green.opacity(0.12))
                .clipShape(Circle())
                .scaleEffect(showIcon ? 1 : 0.5)
                .opacity(showIcon ? 1 : 0)

            Text("Great!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Now let's fill in your medications.")
                .font(.title3)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)

            Text("Adding your medications will help PillPal track your doses and remind you when it's time to take them.")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            NavigationLink {

                MedicationSetupView()

            } label: {

                Text("Continue")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(16)
                    .shadow(color: .blue.opacity(0.3), radius: 8, y: 4)
            }
        }
        .padding(24)
        .onAppear {

            // A small bouncy animation
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                showIcon = true
            }
        }
    }
}

#Preview {
    NavigationStack {
        RegistrationCompleteView()
            .environmentObject(AppData())
    }
}
