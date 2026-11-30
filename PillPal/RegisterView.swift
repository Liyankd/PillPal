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

            VStack(spacing: 20) {

                Text("Let's Get To Know You")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Tell us a little about yourself so we can personalize your experience.")
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)

                TextField(
                    "Full Name",
                    text: $name
                )
                .textFieldStyle(.roundedBorder)

                TextField(
                    "Age",
                    text: $age
                )
                .textFieldStyle(.roundedBorder)
                .keyboardType(.numberPad)

                TextField(
                    "Condition",
                    text: $condition
                )
                .textFieldStyle(.roundedBorder)

                TextField(
                    "Email",
                    text: $email
                )
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)

                TextField(
                    "Caregiver Email (Optional)",
                    text: $caregiverEmail
                )
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)

                Button {

                    appData.userName = name
                    appData.age = age
                    appData.condition = condition
                    appData.email = email
                    appData.caregiverEmail = caregiverEmail

                    navigateToNextScreen = true

                } label: {

                    Text("Continue")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.blue)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }

                NavigationLink(
                    destination: RegistrationCompleteView(),
                    isActive: $navigateToNextScreen
                ) {
                    EmptyView()
                }
            }
            .padding()
        }
        .navigationTitle("Registration")
    }
}

#Preview {

    RegisterView()
        .environmentObject(AppData())
}
