import SwiftUI
import CoreMotion

enum GameState: Equatable {
    case intro
    case feeding(tap: Int)
    case choke
    case silence
    case realization

    case instructBackBlows
    case tiltDown
    case backBlows(count: Int)
    case instructChestThrusts
    case chestThrusts(count: Int)

    case cleared
    case debrief
}

@MainActor
@Observable
final class GameViewModel {

    var state: GameState = .intro
    var lastTapTime: Date? = nil
    var tapRejected: Bool = false
    var metronomeTick: Int = 0
    var metronomeFlash: Bool = false
    var strikeFlash: Bool = false

    private let motionManager = CMMotionManager()
    private var metronomeTask: Task<Void, Never>? = nil

    private let angleLockThreshold: Double = -20.0
    private let strikeForceThreshold: Double = 2.5
    private let minTapInterval: TimeInterval = 0.35
    private let maxTapInterval: TimeInterval = 1.0

    init() {
        AudioManager.shared.warmUp()
    }

    func feedingTap() {
        guard case .feeding(let tap) = state else { return }
        if tap < 3 {
            HapticManager.shared.fireReward()
            AudioManager.shared.playCry()
            state = .feeding(tap: tap + 1)
        } else {

            AudioManager.shared.stopCry()
            AudioManager.shared.playGasp()
            HapticManager.shared.fireHeavy()
            Task { @MainActor in
                try? await Task.sleep(for: .seconds(1))
                self.state = .choke

                try? await Task.sleep(for: .seconds(2))
                self.state = .silence
                UIAccessibility.post(notification: .announcement, argument: "The crying stopped.")

                try? await Task.sleep(for: .seconds(3))
                self.state = .realization
                UIAccessibility.post(notification: .announcement, argument: "The baby is choking. Call 911 or 112 and Save the baby now.")
                AudioManager.shared.playHeartbeat()
            }
        }
    }

    func beginRescue() {
        state = .instructBackBlows
        UIAccessibility.post(notification: .announcement, argument: "Angle head below chest and support the jaw. Tap I understand when ready.")
    }

    func beginBackBlows() {
        state = .backBlows(count: 5)
        UIAccessibility.post(notification: .announcement, argument: "Deliver 5 firm back blows between shoulder blades. Strike using the heel of your hand.")
        startSensors()
    }

    private func transitionToChestThrusts() {
        state = .instructChestThrusts
        UIAccessibility.post(notification: .announcement, argument: "Pushing down two fingers on the center of the chest. Tap I understand when ready.")
    }

    func beginChestThrusts() {
        lastTapTime = nil
        state = .chestThrusts(count: 5)
        UIAccessibility.post(notification: .announcement, argument: "Deliver 5 chest thrusts. Press using two fingers on the screen.")
        startMetronome()
    }

    private func resolve() {
        stopSensors()
        stopMetronome()
        AudioManager.shared.stopHeartbeat()
        state = .cleared
        UIAccessibility.post(notification: .announcement, argument: "Airway cleared. The baby is breathing normally. If the baby becomes unresponsive, begin CPR immediately.")
        AudioManager.shared.playLaugh()
    }

    func reset() {
        stopSensors()
        stopMetronome()
        AudioManager.shared.stopHeartbeat()
        AudioManager.shared.stopCry()
        AudioManager.shared.stopLaugh()
        state = .intro
        lastTapTime = nil
        tapRejected = false
        strikeFlash = false
    }

    private func startSensors() {
        guard motionManager.isDeviceMotionAvailable else { return }
        motionManager.stopDeviceMotionUpdates()
        motionManager.deviceMotionUpdateInterval = 1.0 / 50.0
        motionManager.startDeviceMotionUpdates(to: .main) { [weak self] motion, error in
            guard let self, let motion else { return }
            let pitch = motion.attitude.pitch * (180.0 / .pi)
            let roll  = motion.attitude.roll  * (180.0 / .pi)
            let zAccel = motion.userAcceleration.z
            self.processMotionUpdate(pitch: pitch, roll: roll, zAccel: zAccel)
        }
    }
    private func stopSensors() {
        motionManager.stopDeviceMotionUpdates()
    }

    func processMotionUpdate(pitch: Double, roll: Double, zAccel: Double) {
        switch state {

        case .tiltDown:
            if pitch < angleLockThreshold {
                HapticManager.shared.fireHeavy()
                Task { @MainActor in
                    try? await Task.sleep(for: .milliseconds(400))
                    self.state = .backBlows(count: 5)
                }
            }

        case .backBlows(let count):
            if abs(zAccel) > strikeForceThreshold {
                let now = Date()
                if let last = lastTapTime, now.timeIntervalSince(last) < 0.4 {
                    return
                }
                lastTapTime = now
                let remaining = count - 1
                HapticManager.shared.fireHeavy()

                strikeFlash = true
                Task { @MainActor in
                    try? await Task.sleep(for: .milliseconds(150))
                    self.strikeFlash = false
                }
                if remaining <= 0 {
                    transitionToChestThrusts()
                } else {
                    state = .backBlows(count: remaining)
                    UIAccessibility.post(notification: .announcement, argument: "\(remaining)")
                }
            }

        case .intro, .feeding, .choke, .silence, .realization,
             .instructBackBlows, .instructChestThrusts, .chestThrusts, .cleared, .debrief:
            break
        }
    }

    func registerTap() {
        guard case .chestThrusts(let count) = state else { return }
        let now = Date()
        if let last = lastTapTime {
            let interval = now.timeIntervalSince(last)
            if interval < minTapInterval || interval > maxTapInterval {
                tapRejected = true
                HapticManager.shared.fireError()
                lastTapTime = now
                Task { @MainActor in
                    try? await Task.sleep(for: .milliseconds(300))
                    self.tapRejected = false
                }
                return
            }
        }
        tapRejected = false
        lastTapTime = now
        HapticManager.shared.fireHeavy()
        let remaining = count - 1
        if remaining <= 0 {
            stopMetronome()
            resolve()
        } else {
            state = .chestThrusts(count: remaining)
            UIAccessibility.post(notification: .announcement, argument: "\(remaining)")
        }
    }



    private func startMetronome() {
        stopMetronome()
        metronomeTask = Task { @MainActor in
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(600))
                guard !Task.isCancelled else { break }
                metronomeTick += 1
                metronomeFlash = true
                try? await Task.sleep(for: .milliseconds(100))
                metronomeFlash = false
            }
        }
    }
    private func stopMetronome() {
        metronomeTask?.cancel()
        metronomeTask = nil
        metronomeFlash = false
    }
}
