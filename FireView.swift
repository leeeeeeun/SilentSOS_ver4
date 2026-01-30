import SwiftUI

struct FireView: View {
    @Environment(\.presentationMode) var presentationMode
    
    // 장소 데이터 (이름, 임시 시스템 아이콘)
    let locations = [
        ("아파트", "building.2.fill"),
        ("주택", "house.fill"),
        ("대형 건물", "building.fill"),
        ("지하", "arrow.down.square.fill")
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // 상단 헤더
            ZStack {
                Color(hex: "#F83636").ignoresSafeArea(edges: .top)
                VStack(spacing: 5) {
                    HStack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "chevron.left").font(.title2).foregroundColor(.white)
                        }
                        Spacer()
                    }.padding(.horizontal)
                    Text("화재").font(.system(size: 28, weight: .bold)).foregroundColor(.white)
                    Text("장소를 선택해주세요").font(.system(size: 14)).foregroundColor(.white.opacity(0.8))
                }.padding(.bottom, 20)
            }.frame(height: 120)
            
            // 인디케이터 (1단계)
            HStack(spacing: 8) {
                Circle().fill(Color.red).frame(width: 8, height: 8)
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
            }.padding(.vertical, 25)
            
            // 리스트
            VStack(spacing: 12) {
                ForEach(locations, id: \.0) { loc in
                    NavigationLink(destination: FireDetailView(selectedLocation: loc.0)) {
                        HStack {
                            Image(systemName: loc.1).frame(width: 30) // 아이콘 자리
                            Text(loc.0).font(.system(size: 18, weight: .semibold))
                            Spacer()
                            Image(systemName: "chevron.right").font(.caption).foregroundColor(.gray)
                        }
                        .padding(.horizontal, 20)
                        .frame(width: 350, height: 60)
                        .background(Color(white: 0.95))
                        .foregroundColor(.black)
                        .cornerRadius(15)
                    }
                }
            }
            Spacer()
            
            // 즉시 신고 버튼
            NavigationLink(destination: TimerView()) {
                Text("상황 설명 없이 즉시 신고하기")
                    .font(.headline).foregroundColor(.white)
                    .frame(width: 350, height: 60)
                    .background(Color.black).cornerRadius(15)
            }
            .padding(.bottom, 30)
        }
        .navigationBarHidden(true)
    }
}