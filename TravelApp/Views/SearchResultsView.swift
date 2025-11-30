import SwiftUI

struct Item: Identifiable {
    let id = UUID()
    let name: String
    let image: String
    let description: String
    let category: String
    let link: String
}

struct SearchResultsView: View {
    @State var query: String
    @State var category: String
    @Environment(\.presentationMode) var presentationMode

    // Sample data for different categories
    let items = [
        // Museums
        Item(name: "National Archaeological Museum", image: "m1", description: "A treasure trove of ancient artifacts.", category: "Museums", link: "https://en.wikipedia.org/wiki/National_Archaeological_Museum"),
        Item(name: "Capodimonte Museum", image: "m2", description: "A renowned art gallery in a royal palace.", category: "Museums", link: "https://en.wikipedia.org/wiki/Museo_di_Capodimonte"),
        Item(name: "Capodimonte Museum", image: "m3", description: "A renowned art gallery in a royal palace.", category: "Museums", link: "https://en.wikipedia.org/wiki/Museo_di_Capodimonte"),
        Item(name: "Capodimonte Museum", image: "m4", description: "A renowned art gallery in a royal palace.", category: "Museums", link: "https://en.wikipedia.org/wiki/Museo_di_Capodimonte"),
        Item(name: "Capodimonte Museum", image: "m5", description: "A renowned art gallery in a royal palace.", category: "Museums", link: "https://en.wikipedia.org/wiki/Museo_di_Capodimonte"),
        Item(name: "Capodimonte Museum", image: "m6", description: "A renowned art gallery in a royal palace.", category: "Museums", link: "https://en.wikipedia.org/wiki/Museo_di_Capodimonte"),
        Item(name: "Capodimonte Museum", image: "m7", description: "A renowned art gallery in a royal palace.", category: "Museums", link: "https://en.wikipedia.org/wiki/Museo_di_Capodimonte"),
        Item(name: "Capodimonte Museum", image: "m8", description: "A renowned art gallery in a royal palace.", category: "Museums", link: "https://en.wikipedia.org/wiki/Museo_di_Capodimonte"),
        Item(name: "Capodimonte Museum", image: "m9", description: "A renowned art gallery in a royal palace.", category: "Museums", link: "https://en.wikipedia.org/wiki/Museo_di_Capodimonte"),
        // Restaurants
        Item(name: "Da Michele", image: "r1", description: "Famous pizzeria in Napoli.", category: "Restaurants", link: "https://damichele.net"),
        Item(name: "Palazzo Petrucci", image: "r2", description: "Fine dining with a sea view.", category: "Restaurants", link: "https://palazzopetrucci.it"),
        Item(name: "Palazzo Petrucci", image: "r3", description: "Fine dining with a sea view.", category: "Restaurants", link: "https://palazzopetrucci.it"),
        Item(name: "Palazzo Petrucci", image: "r4", description: "Fine dining with a sea view.", category: "Restaurants", link: "https://palazzopetrucci.it"),
        Item(name: "Palazzo Petrucci", image: "r1", description: "Fine dining with a sea view.", category: "Restaurants", link: "https://palazzopetrucci.it"),
        Item(name: "Palazzo Petrucci", image: "r2", description: "Fine dining with a sea view.", category: "Restaurants", link: "https://palazzopetrucci.it"),
        // Shopping Malls
        Item(name: "Galleria Umberto I", image: "s1", description: "Historic shopping gallery.", category: "Shopping Malls", link: "https://en.wikipedia.org/wiki/Galleria_Umberto_I"),
        Item(name: "La Reggia Designer Outlet", image: "s2", description: "Outlet stores with great discounts.", category: "Shopping Malls", link: "https://www.mcarthurglen.com/en/outlets/it/designer-outlet-la-reggia"),
        // Hiking
        Item(name: "Path of the Gods", image: "h1", description: "A breathtaking hiking trail on the Amalfi Coast.", category: "Hiking", link: "https://en.wikipedia.org/wiki/Path_of_the_Gods"),
        Item(name: "Path of the Gods", image: "h2", description: "A breathtaking hiking trail on the Amalfi Coast.", category: "Hiking", link: "https://en.wikipedia.org/wiki/Path_of_the_Gods"),
        // Night Clubs
        Item(name: "Club Partenopeo", image: "n1", description: "A vibrant nightclub in Naples.", category: "Night Clubs", link: "https://www.clubpartenopeo.it")
    ]

    var filteredItems: [Item] {
        items.filter {
            $0.category == category && (query.isEmpty || $0.name.lowercased().contains(query.lowercased()))
        }
    }

    ///view changed
    var body: some View {
        NavigationView {
            VStack {
                // Header
                HStack {
                    Button {
                        self.presentationMode.wrappedValue.dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                            .foregroundColor(.primary)
                    }

                    Text(category)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .font(.title3)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)

                // Item list
                ScrollView(.vertical, showsIndicators: true) {
                    ForEach(filteredItems) { item in
                        VStack(spacing: 10) {
                            // Image and title
                            HStack {
                                Image(item.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 80, height: 80)
                                    .cornerRadius(10)

                                VStack(alignment: .leading) {
                                    Text(item.name)
                                        .font(.headline)
                                    Text(item.description)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                            }
                            .padding()

                            // Link button
                            Button(action: {
                                if let url = URL(string: item.link) {
                                    UIApplication.shared.open(url)
                                }
                            }) {
                                Text("View Details")
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 10)
                        .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.5)))
                    }
                }
                .padding(.horizontal, 12)
            }
            .navigationBarBackButtonHidden(true)
        }
    }
}

struct SearchResultsView_Previews: PreviewProvider {
    static var previews: some View {
        SearchResultsView(query: "", category: "Museums")
    }
}
