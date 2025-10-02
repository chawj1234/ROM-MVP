import Foundation
import CoreMotion
import Combine
import UIKit

class MotionManager: ObservableObject {
    private let motionManager = CMMotionManager()
    private var cancellables = Set<AnyCancellable>()
    
    @Published var currentAngle: Double = 90.0
    @Published var isTracking = false
    @Published var isMotionAvailable = false
    @Published var selectedOrientation: DeviceOrientation = .portrait
    
    private var baselineRoll: Double = 0.0
    private var baselinePitch: Double = 0.0
    
    enum DeviceOrientation: String, CaseIterable {
        case portrait = "세로"
        case landscape = "가로"
    }
    
    init() {
        checkMotionAvailability()
    }
    
    private func checkMotionAvailability() {
        isMotionAvailable = motionManager.isDeviceMotionAvailable
    }
    
    func setBaseline() {
        guard let deviceMotion = motionManager.deviceMotion else {
            print("데이터가 없다.")
            return
        }
        baselineRoll = deviceMotion.attitude.roll
        baselinePitch = deviceMotion.attitude.pitch
       // baselineyaw = deviceMotion.attitude.yaw
        print("Baseline set - Roll: \(baselineRoll), Pitch: \(baselinePitch) radians")
    }
    
    func resetTo90Degrees() {
        // 현재 각도를 90도로 보정
        currentAngle = 90.0
        
        // 현재 센서 값을 기준점으로 설정하여 90도가 기준이 되도록 함
        guard let deviceMotion = motionManager.deviceMotion else {
            print("데이터가 없다.")
            return
        }
        
        let currentRoll = deviceMotion.attitude.roll
        let currentPitch = deviceMotion.attitude.pitch
        
        // 현재 각도가 90도가 되도록 기준점 조정
        switch selectedOrientation {
        case .portrait:
            // pitch 기준으로 90도가 되도록 baseline 조정
            baselinePitch = currentPitch
        case .landscape:
            // roll 기준으로 90도가 되도록 baseline 조정
            baselineRoll = currentRoll
        }
        
        print("Reset to 90 degrees - Roll: \(baselineRoll), Pitch: \(baselinePitch) radians")
    }
    
    func startTracking() {
        guard isMotionAvailable else {
            print("Device motion not available")
            return
        }
        
        motionManager.deviceMotionUpdateInterval = 1.0 / 60.0 // 60Hz
        
        motionManager.startDeviceMotionUpdates(to: .main) { [weak self] (motion, error) in
            guard let self = self, let motion = motion else {
                if let error = error {
                    print("Motion update error: \(error)")
                }
                return
            }
            
            self.updateAngle(from: motion)
        }
        
        isTracking = true
    }
    
    func stopTracking() {
        motionManager.stopDeviceMotionUpdates()
        isTracking = false
    }
    
    private func updateAngle(from motion: CMDeviceMotion) {
        let currentRoll = motion.attitude.roll
        let currentPitch = motion.attitude.pitch
        
        var angleDifference: Double = 0.0
        
        // 사용자가 선택한 방향에 따라 적절한 축 사용
        switch selectedOrientation {
        case .portrait: // 세로 방향 - pitch 사용
            angleDifference = baselinePitch - currentPitch
            
        case .landscape: // 가로 방향 - roll 사용
            angleDifference = baselineRoll - currentRoll
        }
        
        let calculatedAngle = 90.0 - (angleDifference * 180.0 / .pi)
        
        // 0도에서 150도 사이로 제한
        currentAngle = max(0, min(150, calculatedAngle))
    }
    
    deinit {
        stopTracking()
    }
}
