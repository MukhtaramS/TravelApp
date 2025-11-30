import SwiftUI

struct LocationView: View {
    var animation: Namespace.ID
    @EnvironmentObject var viewModel: TravelAppViewModel
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Environment(\.safeAreaInsets) private var safeAreaInsets
    var location: Location // Accept the location as a parameter
    
    var body: some View {
        ZStack(alignment: .top) {
            Image(location.image)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: UIScreen.main.bounds.height * 0.5)
                .zIndex(1)
            
            VStack {
                // Top bar
                HStack {
                    Button {
                        self.presentationMode.wrappedValue.dismiss()
                    } label: {
                        Image(systemName: "arrow.left")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                            .foregroundColor(.primary)
                            .padding(12)
                            .background(Color(.systemBackground))
                            .cornerRadius(40)
                            .clipped()
                    }
                    Spacer()
                    Button {
                        // Favorite action
                    } label: {
                        Image(systemName: "heart.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                            .foregroundColor(Color("green"))
                            .padding(12)
                            .background(Color(.systemBackground))
                            .cornerRadius(40)
                            .clipped()
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, safeAreaInsets.top)
                .zIndex(2)
                
                Spacer()
                
                VStack(spacing: 16) {
                    // Location Details
                    HStack {
                        Text(location.name)
                            .font(.title)
                            .bold()
                        Spacer()
                        Text("€ \(location.startPrice)")
                            .font(.title)
                            .foregroundColor(Color("green"))
                            .bold()
                    }
                    HStack {
                        Image(systemName: "star.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                            .foregroundColor(.yellow)
                            .padding(.trailing, 4)
                        Text("\(location.rating, specifier: "%.1f") (\(location.reviews) reviews)")
                            .foregroundColor(.gray)
                        Spacer()
                    }
                    .padding(.top, 12)
                    
                    Text(location.description)
                        .foregroundColor(.gray)
                        .padding(.vertical, 24)
                    
                    // Additional Info
                    HStack {
                        InfoCard(icon: "clock.fill", label: location.duration, description: "Duration")
                        Spacer()
                        InfoCard(icon: "mappin.circle.fill", label: location.distance, description: "Distance")
                        Spacer()
                        
                    }
                    
                    Spacer()
                    
                    // Booking Button
                    HStack {
                        Button {
                            // Price action
                        } label: {
                            VStack {
                                Text("€ \(location.startPrice)")
                                    .foregroundColor(Color("green"))
                                    .bold()
                            }
                            .frame(maxWidth: UIScreen.main.bounds.width * 0.33)
                            .cornerRadius(50)
                            .overlay {
                                RoundedRectangle(cornerRadius: 50)
                                    .stroke(Color("green"), lineWidth: 2)
                                    .frame(height: 57)
                            }
                        }
                        
                        Spacer()
                        
                        NavigationLink {
                            PaymentView()
                        } label: {
                            ButtonLabel(isDisabled: false, label: "Book now")
                                .frame(maxWidth: UIScreen.main.bounds.width * 0.48)
                                .cornerRadius(50)
                                .shadow(color: .black.opacity(0.2), radius: 10, x: 2, y: 10)
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, safeAreaInsets.bottom)
                .frame(maxWidth: .infinity, maxHeight: UIScreen.main.bounds.height * 0.52)
                .background(Color(.systemBackground))
                .cornerRadius(50)
            }
            .zIndex(2)
        }
        .ignoresSafeArea()
        .navigationBarBackButtonHidden()
        .navigationBarHidden(true)
        .frame(maxHeight: UIScreen.main.bounds.height)
        .background(Color(.systemBackground))
    }
}

struct InfoCard: View {
    var icon: String
    var label: String
    var description: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 18, height: 18)
                .foregroundColor(.blue)
                .padding(.top, 3)
            VStack(alignment: .leading) {
                Text(label)
                    .bold()
                Text(description)
                    .foregroundColor(.gray)
            }
        }
    }
}
