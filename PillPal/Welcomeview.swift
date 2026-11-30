 import SwiftUI

struct WelcomeView: View {

    var body: some View {

        NavigationStack {

            ZStack {

                LinearGradient(
                    colors: [
                        Color.blue.opacity(0.15),
                        Color.white
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 25) {

                    Spacer()

                    Image(systemName: "pills.fill")
                        .font(.system(size: 90))
                        .foregroundColor(.blue)

                    Text("PillPal")
                        .font(.system(size: 40))
                        .fontWeight(.bold)

                    Text("Never miss a medication again.")
                        .font(.title3)
                        .foregroundColor(.secondary)

                    Text("""
Track doses, build healthy habits,
and stay on top of your treatment.
""")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)

                    VStack(alignment: .leading,
                           spacing: 15) {

                        Label(
                            "Easy medication tracking",
                            systemImage: "checkmark.circle.fill"
                        )

                        Label(
                            "Daily reminders",
                            systemImage: "bell.fill"
                        )

                        Label(
                            "Clear medication history",
                            systemImage: "clock.fill"
                        )

                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.white)
                    .cornerRadius(20)
                    .shadow(
                        color: .black.opacity(0.05),
                        radius: 6
                    )

                    Spacer()

                    NavigationLink {

                        RegisterView()

                    } label: {

                        Text("Get Started")

                            .fontWeight(.semibold)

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
    }
}

#Preview {
    WelcomeView()
}
