import SwiftUI

struct WelcomeView: View {

    // NEW: starts as false, becomes true when the screen appears.
    // We use it to fade and slide the content in.
    @State private var showContent = false

    var body: some View {

        NavigationStack {

            ZStack {

                // Soft blue at the top fading into the normal background.
                // Color(.systemBackground) is white in light mode and black in dark mode.
                LinearGradient(
                    colors: [
                        Color.blue.opacity(0.18),
                        Color(.systemBackground)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 24) {

                    Spacer()

                    // NEW: the pill icon now sits inside a blue circle
                    Image(systemName: "pills.fill")
                        .font(.system(size: 55))
                        .foregroundColor(.white)
                        .frame(width: 120, height: 120)
                        .background(Color.blue)
                        .clipShape(Circle())
                        .shadow(color: .blue.opacity(0.3), radius: 10, y: 5)
                        .scaleEffect(showContent ? 1 : 0.6)

                    VStack(spacing: 8) {

                        Text("PillPal")
                            .font(.system(size: 40, weight: .bold))

                        Text("Never miss a medication again.")
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundColor(.secondary)
                    }

                    Text("Track doses, build healthy habits,\nand stay on top of your treatment.")
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.gray)

                    // Feature list inside a white card
                    VStack(alignment: .leading, spacing: 16) {

                        featureRow(text: "Easy medication tracking", icon: "checkmark.circle.fill")

                        featureRow(text: "Daily reminders", icon: "bell.fill")

                        featureRow(text: "Clear medication history", icon: "clock.fill")
                    }
                    .padding(20)
                    .background(Color(.systemBackground))
                    .cornerRadius(20)
                    .shadow(color: .black.opacity(0.06), radius: 10, y: 4)
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 20)

                    Spacer()

                    // CHANGED: "Get Started" was replaced by two buttons.
                    // Register = new users, Sign In = users who already registered.
                    VStack(spacing: 12) {

                        // Main button (filled blue)
                        NavigationLink {

                            RegisterView()

                        } label: {

                            Text("Register")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(16)
                                .shadow(color: .blue.opacity(0.3), radius: 8, y: 4)
                        }

                        // Second button (light blue), so it is clear which one is the main action
                        NavigationLink {

                            LoginView()

                        } label: {

                            Text("Sign In")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue.opacity(0.12))
                                .foregroundColor(.blue)
                                .cornerRadius(16)
                        }
                    }
                }
                .padding(24)
            }
            .onAppear {

                // NEW: a gentle animation when the app opens
                withAnimation(.easeOut(duration: 0.6)) {
                    showContent = true
                }
            }
        }
    }

    // NEW: one row of the feature list (icon + text).
    // Writing it once here saves us from repeating the same code three times.
    func featureRow(text: String, icon: String) -> some View {

        HStack(spacing: 12) {

            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 28)

            Text(text)
                .fontWeight(.medium)

            Spacer()
        }
    }
}

#Preview {
    WelcomeView()
        .environmentObject(AppData())
}
