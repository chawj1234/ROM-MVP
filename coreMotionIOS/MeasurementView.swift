import SwiftUI

struct MeasurementView: View {
    @ObservedObject var motionManager: MotionManager
    @Binding var showCalibration: Bool
    @Binding var showMeasurement: Bool
    
    var body: some View {
        VStack(spacing: 50) {
            Text("팔꿈치 각도")
                .font(.title)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            Spacer()
            
            VStack(spacing: 20) {
                Text("\(Int(motionManager.currentAngle))°")
                    .font(.system(size: 120, weight: .bold, design: .rounded))
                    .foregroundColor(.blue)
                
                Text("현재 각도")
                    .font(.title2)
                    .foregroundColor(.secondary)
                
                // 방향 선택 UI
                VStack(spacing: 10) {
                    Text("기기 방향 선택")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    HStack(spacing: 20) {
                        Button(action: {
                            motionManager.selectedOrientation = .portrait
                        }) {
                            Text("세로")
                                .font(.caption)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(motionManager.selectedOrientation == .portrait ? Color.blue : Color.gray.opacity(0.2))
                                .foregroundColor(motionManager.selectedOrientation == .portrait ? .white : .primary)
                                .cornerRadius(8)
                        }
                        
                        Button(action: {
                            motionManager.selectedOrientation = .landscape
                        }) {
                            Text("가로")
                                .font(.caption)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(motionManager.selectedOrientation == .landscape ? Color.blue : Color.gray.opacity(0.2))
                                .foregroundColor(motionManager.selectedOrientation == .landscape ? .white : .primary)
                                .cornerRadius(8)
                        }
                    }
                }
            }
            
            Spacer()
            
            VStack(spacing: 20) {
                HStack(spacing: 30) {
                    Button(motionManager.isTracking ? "측정 중지" : "측정 시작") {
                        if motionManager.isTracking {
                            motionManager.stopTracking()
                        } else {
                            motionManager.startTracking()
                        }
                    }
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
                    .font(.title2)
                    
                    Button("기준점 재설정") {
                        motionManager.resetTo90Degrees()
                    }
                    .foregroundColor(.blue)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.blue, lineWidth: 2)
                    )
                    .font(.title2)
                }
                
                if motionManager.isTracking {
                    HStack {
                        Circle()
                            .fill(Color.green)
                            .frame(width: 12, height: 12)
                        
                        Text("측정 중")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding(.bottom, 40)
        }
        .background(Color(.systemBackground))
        .onAppear {
            // MeasurementView가 나타날 때 자동으로 기준점 설정
            motionManager.setBaseline()
        }
        .onDisappear {
            motionManager.stopTracking()
        }
    }
}

#Preview {
    MeasurementView(
        motionManager: MotionManager(),
        showCalibration: .constant(false),
        showMeasurement: .constant(false)
    )
}