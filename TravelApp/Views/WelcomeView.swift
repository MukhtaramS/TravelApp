import SwiftUI

struct WelcomeView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        ZStack {
            // Fullscreen Image
            Image("unnamed")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            // Overlay text and navigation button
            VStack {
                // Welcome Text
                Text("Welcome")
                    .bold()
                    .font(.largeTitle)
                    .foregroundColor(.black) // Adjust color as needed
                    .shadow(color: .black.opacity(0.7), radius: 5, x: 2, y: 2)
                    .padding(.top, 100)

                Spacer()

                // Navigation Button
                NavigationLink(destination: OnboardingView()) {
                    VStack {
                        Image(systemName: "arrow.right")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(Color("black"))
                            .frame(width: 24, height: 24)
                            .bold()
                    }
                    .frame(width: 84, height: 84)
                    .background(colorScheme == .dark ? Color(.secondarySystemBackground) : Color(.systemBackground))
                    .cornerRadius(42)
                    .shadow(color: .primary.opacity(0.8), radius: 30, x: 4, y: 16)
                }
                .padding(.bottom, 70)
                .padding(.horizontal, 34)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }
}

struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView()
    }
}
