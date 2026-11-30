//
//  RegisterComplete.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI

struct RegistrationCompleteView: View {

    var body: some View {

        VStack(spacing: 30) {

            Spacer()

            Image(systemName: "person.crop.circle.badge.checkmark")
                .font(.system(size: 100))
                .foregroundColor(.green)

            Text("Great!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Now let's fill in your medications.")
                .font(.title3)
                .multilineTextAlignment(.center)

            Text("Adding your medications will help PillPal track your doses and remind you when it's time to take them.")
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            NavigationLink {

                MedicationSetupView()

            } label: {

                Text("Continue")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.blue)
                    .foregroundColor(.white)
                    .cornerRadius(15)
            }
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        RegistrationCompleteView()
    }
}
