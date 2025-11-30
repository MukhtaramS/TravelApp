//
//  Screen.swift
//  TravelApp
//
//  Created by Mukhtaram Sulaimonov on 19/11/24.
//


//
//  MainView.swift
//  TravelApp
//
//  Created by Cyboticx LLC on 01/12/2022.
//

import SwiftUI

struct Screen: Identifiable {
    var id = UUID()
    var label: String
    var icon_default: String
    var icon_active: String
    var tag: Int
}

struct MainView: View {
    @State private var activeScreen: Int = 0
    @EnvironmentObject var viewModel: TravelAppViewModel

    var screens: [Screen] = [
        .init(label: "Home", icon_default: "house", icon_active: "house.fill", tag: 0),
        .init(label: "Explore", icon_default: "magnifyingglass", icon_active: "magnifyingglass.circle.fill", tag: 1),
        .init(label: "Profile", icon_default: "person", icon_active: "person.fill", tag: 3),
    ]

    var body: some View {
        VStack {
            // Tab Content
            TabView(selection: $activeScreen) {
                HomeView()
                    .tag(0)
                ExploreView()
                    .tag(1)
                NotificationsView()
                    .tag(2)
                ProfileView()
                    .tag(3)
            }

            // Custom Bottom Navigation
            HStack {
                ForEach(screens) { screen in
                    Spacer()

                    Button {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0.7)) {
                            activeScreen = screen.tag
                        }
                    } label: {
                        VStack(spacing: 5) {
                            ZStack {
                                // Background for Active Button
                                if activeScreen == screen.tag {
                                    Circle()
                                        .fill(Color("green").opacity(0.2))
                                        .frame(width: 50, height: 50)
                                        .scaleEffect(1.2)
                                        .animation(.easeInOut(duration: 0.3), value: activeScreen)
                                }
                                // Icon
                                Image(systemName: activeScreen == screen.tag ? screen.icon_active : screen.icon_default)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 24, height: 24)
                                    .foregroundColor(activeScreen == screen.tag ? Color("green") : .gray)
                            }
                            // Label for Active Screen
                            if activeScreen == screen.tag {
                                Text(screen.label)
                                    .font(.caption)
                                    .foregroundColor(Color("green"))
                                    .transition(.opacity.combined(with: .scale))
                                    .animation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0.7), value: activeScreen)
                            }
                        }
                    }

                    Spacer()
                }
            }
            .padding(.vertical, 10)
            .background(.ultraThinMaterial)
            .cornerRadius(20, corners: [.topLeft, .topRight])
            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -5)
            .padding(.horizontal)
        }
        .edgesIgnoringSafeArea(.bottom)
        .navigationBarHidden(true)
    }
}

// Helper View Modifier for Rounded Corners
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

// Rounded Corner Shape
struct RoundedCorner: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView().environmentObject(TravelAppViewModel())
    }
}

private struct SafeAreaInsetsKey: EnvironmentKey {
    static var defaultValue: EdgeInsets {
        (UIApplication.shared.windows.first(where: { $0.isKeyWindow })?.safeAreaInsets ?? .zero).insets
    }
}

extension EnvironmentValues {
    
    var safeAreaInsets: EdgeInsets {
        self[SafeAreaInsetsKey.self]
    }
}

private extension UIEdgeInsets {
    
    var insets: EdgeInsets {
        EdgeInsets(top: top, leading: left, bottom: bottom, trailing: right)
    }
}
