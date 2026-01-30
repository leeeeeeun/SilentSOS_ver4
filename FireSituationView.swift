import SwiftUI

struct FireSituationView: View {
    @Environment(\.presentationMode) var presentationMode
    let location: String
    let detail: String
    
    let situations = [
        ("연기만 보임", "smoke.fill"),
        ("작은 불씨", "flame"),
        ("크게 번짐", "flame.fill"),
        ("폭발/소리", "burst.fill")
    ]

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Color(hex: "#F83636").ignoresSafeArea(edges: .top)
                Text("상황 선택").font(.title).bold().foregroundColor(.white).padding(.bottom, 20)
            }.frame(height: 120)

            HStack(spacing: 8) {
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
                Circle().fill(Color.red).frame(width: 8, height: 8)
            }.padding(.vertical, 25)

            VStack(spacing: 12) {
                ForEach(situations, id: \.0) { sit in
                    NavigationLink(destination: TimerView()) {
                        HStack {
                            Image(systemName: sit.1).foregroundColor(.red).frame(width: 40)
                            Text(sit.0).font(.system(size: 18, weight: .bold))
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .frame(width: 350, height: 70)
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