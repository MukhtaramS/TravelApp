import Foundation

struct CountryData: Hashable {
    var name: String;
    var flag: String;
}
struct Location: Identifiable {
    var id = UUID()
    var name: String
    var startPrice: Int
    var image: String
    var categoryValue: Int
    var description: String
    var rating: Double
    var reviews: Int
    var distance: String
    var duration: String
    var weather: String
}

struct Tab: Identifiable {
    var id = UUID()
    var label: String
    var value: Int
}

struct TravelEntry: Identifiable {
    var id = UUID()
    var location: String
    var date: Date
    var description: String
}

final class TravelAppViewModel: ObservableObject {
    @Published var countriesData: [CountryData] = []
    @Published var country: CountryData;
    @Published var isLocationViewVisible: Bool = false;
    @Published var locationData: [Location] = []
    @Published var tabs: [Tab] = []
    
    init() {
            country = CountryData(name: "", flag: "")
            countriesData = getCountries();
        locationData = [
                    .init(name: "Pompeii", startPrice: 18, image: "Pompeii", categoryValue: 0, description: "Explore historic art and artifacts.", rating: 4.8, reviews: 2300, distance: "2 km", duration: "2 hours", weather: "Sunny"),
                    .init(name: "Archeologico Nazionale", startPrice: 20, image: "Archeologico", categoryValue: 0, description: "Explore historic art and artifacts.", rating: 4.8, reviews: 2300, distance: "2 km", duration: "2 hours", weather: "Sunny"),
                    .init(name: "Sansevero Chapel", startPrice: 25, image: "Sansevero", categoryValue: 0, description: "Explore historic art and artifacts.", rating: 4.8, reviews: 2300, distance: "2 km", duration: "2 hours", weather: "Sunny"),
                    
                        .init(name: "Night Life", startPrice: 1000, image: "istockphoto-500831306-612x612", categoryValue: 2, description: "Experience vibrant city nightlife.", rating: 4.9, reviews: 3200, distance: "1 km", duration: "All night",  weather: "Clear"),
                    .init(name: "Bike Ride", startPrice: 1000, image: "images", categoryValue: 3, description: "Explore historic art and artifacts.", rating: 4.8, reviews: 2300, distance: "2 km", duration: "2 hours",  weather: "Sunny"),
                    .init(name: "Kyaking", startPrice: 1500, image: "kyak", categoryValue: 4, description: "Explore historic art and artifacts.", rating: 4.8, reviews: 2300, distance: "2 km", duration: "2 hours",  weather: "Sunny"),
                    .init(name: "Shopping", startPrice: 1000, image: "shopping", categoryValue: 1, description: "Explore historic art and artifacts.", rating: 4.8, reviews: 2300, distance: "2 km", duration: "2 hours",  weather: "Sunny"),
                    .init(name: "Bar", startPrice: 1000, image: "bar", categoryValue: 2, description: "Explore historic art and artifacts.", rating: 4.8, reviews: 2300, distance: "2 km", duration: "2 hours", weather: "Sunny"),
                    .init(name: "Island, USA", startPrice: 1000, image: "location_3", categoryValue: 6, description: "Explore historic art and artifacts.", rating: 4.8, reviews: 2300, distance: "2 km", duration: "2 hours",  weather: "Sunny"),
        ]
            tabs = [
                .init(label: "All", value: -1),
                .init(label: "Museum", value: 0),
                .init(label: "Shopping", value: 1),
                .init(label: "Night Life", value: 2),
                .init(label: "Bike Ride", value: 3),
                .init(label: "Kyaking", value: 4),
                .init(label: "Sports", value: 5),
                .init(label: "Tours", value: 6),
            ]
        }
    func getCountries() -> [CountryData] {
        var data: [CountryData] = []
        for code in NSLocale.isoCountryCodes  {
            
            let flag = String.emojiFlag(for: code)
            let id = NSLocale.localeIdentifier(fromComponents: [NSLocale.Key.countryCode.rawValue: code])

            if let name = NSLocale(localeIdentifier: "en_UK").displayName(forKey: NSLocale.Key.identifier, value: id) {

                data.append(CountryData(name: name, flag: flag!))
                
                if code == Locale.current.language.region?.identifier {
                    country = CountryData(name: name, flag: flag!)
                }
                
            }else{
                 
            }
            
        }
        return data
    }
    
    func setCountry(data: CountryData) {
        country = data
    }
    
    func toggleLocationView() {
        isLocationViewVisible.toggle()
    }
    
    func setLocationView(state: Bool) {
        isLocationViewVisible = state
    }
}


extension String {

    static func emojiFlag(for countryCode: String) -> String! {
        func isLowercaseASCIIScalar(_ scalar: Unicode.Scalar) -> Bool {
            return scalar.value >= 0x61 && scalar.value <= 0x7A
        }

        func regionalIndicatorSymbol(for scalar: Unicode.Scalar) -> Unicode.Scalar {
            precondition(isLowercaseASCIIScalar(scalar))

            // 0x1F1E6 marks the start of the Regional Indicator Symbol range and corresponds to 'A'
            // 0x61 marks the start of the lowercase ASCII alphabet: 'a'
            return Unicode.Scalar(scalar.value + (0x1F1E6 - 0x61))!
        }

        let lowercasedCode = countryCode.lowercased()
        guard lowercasedCode.count == 2 else { return nil }
        guard lowercasedCode.unicodeScalars.reduce(true, { accum, scalar in accum && isLowercaseASCIIScalar(scalar) }) else { return nil }

        let indicatorSymbols = lowercasedCode.unicodeScalars.map({ regionalIndicatorSymbol(for: $0) })
        return String(indicatorSymbols.map({ Character($0) }))
    }
}
