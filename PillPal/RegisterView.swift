import SwiftUI

struct RegisterView: View {

    @EnvironmentObject var appData: AppData

    @State private var name = ""
    @State private var age = ""
    @State private var condition = ""
    @State private var email = ""
    @State private var caregiverEmail = ""

    @State private var navigateToNextScreen = false

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 20) {

                // Header
                VStack(alignment: .leading, spacing: 8) {

                    Text("Let's Get To Know You")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Tell us a little about yourself so we can personalize your experience.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.bottom, 8)

                // NEW: each field has a small title above it
                // and a soft grey background instead of a thin border.
                Text("Full Name")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                TextField("e.g. Sara Ahmad", text: $name)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                Text("Age")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                TextField("e.g. 35", text: $age)
                    .keyboardType(.numberPad)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                Text("Condition")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                TextField("e.g. High blood pressure", text: $condition)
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

                Text("Caregiver Email (Optional)")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                TextField("caregiver@example.com", text: $caregiverEmail)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                Button {

                    appData.userName = name
                    appData.age = age
                    appData.condition = condition
                    appData.email = email
                    appData.caregiverEmail = caregiverEmail

                    navigateToNextScreen = true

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
                .padding(.top, 10)
            }
            .padding(24)
        }
        .navigationTitle("Registration")
        .navigationBarTitleDisplayMode(.inline)

        // CHANGED: the old NavigationLink(isActive:) is deprecated.
        // This is the newer, simpler way to move to the next screen
        // when navigateToNextScreen becomes true.
        .navigationDestination(isPresented: $navigateToNextScreen) {
            RegistrationCompleteView()
        }
    }
}

#Preview {
    NavigationStack {
        RegisterView()
            .environmentObject(AppData())
    }
}
