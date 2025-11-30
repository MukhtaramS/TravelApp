import SwiftUI

struct Detail: Identifiable {
    let id = UUID()
    var label: String
    var value: String
}

struct SpecialRequest: Identifiable {
    let id = UUID()
    var label: String
    var value: Int
}

struct PaymentView: View {
    @Environment(\.presentationMode) var presentationMode;
    @Environment(\.colorScheme) var colorScheme;
    
    @State var selection: Int = 0;
    @State var selectedSpecialRequests: [Int] = [];
    
    var details: [Detail] = [
        .init(label: "Name", value: "Sameer"),
        .init(label: "Date", value: "28/12/2024"),
        .init(label: "Time", value: "9:00 AM"),
        .init(label: "Description", value: "Museum"),
    ]
    
    var specialRequests: [SpecialRequest] = [
        .init(label: "Veg", value: 0),
        .init(label: "No Smoke", value: 1),
        .init(label: "Gluten free", value: 2),
        .init(label: "No Train", value: 3),
        .init(label: "Only Male", value: 4),
        .init(label: "Only Female", value: 4),
    ]
    
    var body: some View {
        VStack {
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
                
                Text("Details")
                    .frame(maxWidth: .infinity, alignment: .center)
                    .offset(x: -10)
                    .font(.title3)
            }
            .padding(.horizontal, 12)
            .padding(.top, 6)
            .padding(.bottom, 12)
            .frame(maxWidth: .infinity)
            
            ScrollView(.vertical, showsIndicators: true) {
                
                HStack(alignment: .top, spacing: 0) {
                    Image("m3")
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: 70, maxHeight: 70)
                        .cornerRadius(12)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Museum")
                        
                        Spacer()
                        
                        HStack {
                            HStack {
                                Image(systemName: "star.fill")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 12, height: 12)
                                    .foregroundColor(.white)
                                
                                Text("4.8")
                                    .foregroundColor(.white)
                                    .font(.caption)
                                    .bold()
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 6)
                            .background(RoundedRectangle(cornerRadius: 8).foregroundColor(Color("green")))
                            
                            Text("(4234 Reviews)")
                                .font(.caption)
                                .foregroundColor(Color("accent"))
                                .padding(.leading, 4)
                        }
                    }
                    .padding(.bottom, 1)
                    .padding(.leading, 12)
                    .frame(maxHeight: .infinity)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 16)
                
                ForEach(details) {detail in
                    HStack {
                        Text(detail.label)
                            .foregroundColor(Color("accent"))
                            .font(.footnote)
                        
                        Spacer()
                        
                        Text(detail.value)
                            .foregroundColor(Color("purple"))
                            .font(.footnote)
                    }
                    .padding(.vertical, 14)
                
                    Rectangle()
                        .frame(maxWidth: .infinity, maxHeight: 1)
                        .foregroundColor(Color("accent").opacity(colorScheme == .dark ? 0.4 : 0.15))
                }
                
                HStack {
                    Text("Total")
                        .foregroundColor(Color("accent"))
                        .font(.footnote) + Text(" (with taxes & fee)")
                        .foregroundColor(Color("accent"))
                        .font(.caption)
                    
                    Spacer()
                    
                    Text("$250")
                        .foregroundColor(Color("purple"))
                        .font(.footnote)
                }
                .padding(.vertical, 14)
                
                Text("Special Request")
                    .foregroundColor(Color("purple"))
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 24)
                    .padding(.bottom, 12)
                
                LazyVGrid(columns: [
                    GridItem(.adaptive(minimum: UIScreen.main.bounds.width * 0.4))
                ], alignment: .leading, spacing: 0) {
                    ForEach(specialRequests)  { specialRequest in
                        Button {
                            if selectedSpecialRequests.contains(specialRequest.value) {
                                let index = selectedSpecialRequests.firstIndex(of: specialRequest.value)
                                if (index != nil) {
                                    selectedSpecialRequests.remove(at: index ?? 0)
                                }
                            } else {
                                selectedSpecialRequests.insert(specialRequest.value, at: 0)
                            }
                                
                        } label: {
                            HStack {
                                RadioButton(isSelected: selectedSpecialRequests.contains(specialRequest.value))
                                            
                                Text(specialRequest.label)
                                    .font(.footnote)
                                    .foregroundColor(Color("accent"))
                            }
                            .padding(.vertical, 6)
                            .padding(.leading, 3)
                            .padding(.bottom, 6)
                        }

                    }
                }
                
                HStack {
                    Text("Add Details")
                        .foregroundColor(Color("purple"))
                        .font(.body)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, 24)
                    
                    Spacer()
                    
                    NavigationLink {
                        Text("d")
                    } label: {
                        Text("+ Add new Details")
                            .foregroundColor(Color("accent"))
                            .font(.footnote)
                            .padding(.top, 24)
                    }

                }
                .padding(.bottom, 32)
                .frame(maxWidth: .infinity)
                
                NavigationLink {
                    Text("")
                } label: {
                    ButtonLabel(isDisabled: false, label: "Add")
                }
            }
            .padding(.horizontal, 12)
        }
        .padding(.horizontal, 12)
        .navigationBarBackButtonHidden()
        .navigationBarHidden(true)
    }
}

struct PaymentView_Previews: PreviewProvider {
    static var previews: some View {
        PaymentView()
    }
}

struct RadioButton: View {
    var isSelected: Bool = false;
    
    var body: some View {
        VStack {
            if isSelected {
                VStack {}
                .frame(width: 12, height: 12)
                .background(Circle().foregroundColor(Color("purple")))
            }
        }
        .frame(width: 20, height: 20)
        .background(Circle().stroke(Color("accent"), lineWidth: 1.5))
    }
}
