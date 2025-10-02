import SwiftUI

struct ContentView: View {
    @StateObject private var motionManager = MotionManager()
    @State private var showCalibration = false
    @State private var showMeasurement = false
    
    var body: some View {
        NavigationView {
            if !showCalibration && !showMeasurement {
                AttachmentGuideView(
                    showCalibration: $showCalibration,
                    showMeasurement: $showMeasurement
                )
                .navigationTitle("팔꿈치 측정")
                .navigationBarTitleDisplayMode(.inline)
            } else {
                MeasurementView(
                    motionManager: motionManager,
                    showCalibration: $showCalibration,
                    showMeasurement: $showMeasurement
                )
                .navigationTitle("측정")
                .navigationBarTitleDisplayMode(.inline)
                .navigationBarBackButtonHidden(true)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("뒤로") {
                            motionManager.stopTracking()
                            showMeasurement = false
                            showCalibration = false
                        }
                    }
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}
//
//#Preview {
//    ContentView()
//}
