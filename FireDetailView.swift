import SwiftUI

struct FireDetailView: View {
    @Environment(\.presentationMode) var presentationMode
    let selectedLocation: String
    let details = ["거실", "주방", "침실", "베란다/다용도실", "기타"]

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Color(hex: "#F83636").ignoresSafeArea(edges: .top)
                VStack {
                    HStack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "chevron.left").foregroundColor(.white)
                        }
                        Spacer()
                    }.padding(.horizontal)
                    Text(selectedLocation).font(.title).bold().foregroundColor(.white)
                }.padding(.bottom, 20)
            }.frame(height: 120)

            HStack(spacing: 8) {
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
                Circle().fill(Color.red).frame(width: 8, height: 8)
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
            }.padding(.vertical, 25)

            VStack(spacing: 12) {
                ForEach(details, id: \.self) { detail in
                    NavigationLink(destination: FireSituationView(location: selectedLocation, detail: detail)) {
                        HStack {
                            Text(detail).font(.system(size: 18, weight: .semibold))
                            Spacer()
                            Image(systemName: "chevron.right").font(.caption).foregroundColor(.gray)
                        }
                        .padding(.horizontal, 25)
                        .frame(width: 350, height: 60)
                        .background(Color(white: 0.95))
                        .foregroundColor(.black)
                        .cornerRadius(15)
                    }
                }
            }
            Spacer()
        }
        .navigationBarHidden(true)
    }
}