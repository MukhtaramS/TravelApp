import SwiftUI

struct SearchView: View {
    @State private var cityName: String = ""
    @State private var selectedCategory: String = "Museums"
    @State private var categories = ["Museums", "Restaurants", "Shopping Malls", "Hiking", "Biking", "Night Clubs"]
    
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(spacing: 0) {
            // Title
            HStack {
                Button {
                        presentationMode.wrappedValue.dismiss()
                               } label: {
                                   Image(systemName: "chevron.left")
                                       .foregroundColor(.blue)
                                       .padding()
                                       .background(Circle().fill(Color(.darkgrey)))
                               }
                
                Text("Search")
                    .bold()
                    .font(.title2)

                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 24)
            .frame(maxWidth: .infinity)

            // City search field
            HStack {
                Image(systemName: "magnifyingglass")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                    .foregroundColor(Color.gray)

                TextField("Activity", text: $cityName)
                    .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 18)
            .frame(maxWidth: .infinity)
            .frame(height: 44)
            .background(RoundedRectangle(cornerRadius: 12).foregroundColor(Color(.systemGray6)))
            .padding(.horizontal, 12)
            .padding(.bottom, 16)

            // Category selection.hidden()
            Picker("Category", selection: $selectedCategory) {
                ForEach(categories, id: \.self) {
                    Text($0)
                       // .hidden()
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(.horizontal, 12)
            .padding(.bottom, 32)
           // .hidden()
           // .foregroundColor(.secondary)
            

            Spacer()

            // Search button
            NavigationLink(destination: SearchResultsView(query: cityName, category: selectedCategory)) {
                Text("Search")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 12)
        }
        .padding(.horizontal, 12)
        .navigationBarHidden(true)
    }
}

struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
        SearchView()
    }
}
