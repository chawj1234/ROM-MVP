import SwiftUI

struct AttachmentGuideView: View {
    @Binding var showCalibration: Bool
    @Binding var showMeasurement: Bool
    
    var body: some View {
        VStack(spacing: 40) {
            Text("휴대폰 부착 방법")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            VStack(spacing: 20) {
                GuideItem(
                    number: "1",
                    text: "전완 중앙에 휴대폰 부착",
                    detail: "팔꿈치에서 5-10cm 아래쪽"
                )
                
                GuideItem(
                    number: "2",
                    text: "화면이 하늘을 향하도록",
                    detail: "화면이 위를 보게 배치"
                )
                
                GuideItem(
                    number: "3",
                    text: "홈버튼이 손목 방향",
                    detail: "세로 방향으로 고정"
                )
                
                GuideItem(
                    number: "4",
                    text: "밴드로 단단히 고정",
                    detail: "움직이지 않도록 고정"
                )
            }
            .padding(.horizontal, 20)
            
            Spacer()
            
            Button("부착 완료") {
                showCalibration = false
                showMeasurement = true
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .cornerRadius(10)
            .font(.title2)
            .padding(.bottom, 40)
        }
        .background(Color(.systemBackground))
    }
}

struct GuideItem: View {
    let number: String
    let text: String
    let detail: String
    
    var body: some View {
        HStack(spacing: 15) {
            Circle()
                .fill(Color.blue)
                .frame(width: 30, height: 30)
                .overlay(
                    Text(number)
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(text)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(detail)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(.horizontal, 10)
    }
}

#Preview {
    AttachmentGuideView(
        showCalibration: .constant(false),
        showMeasurement: .constant(false)
    )
}