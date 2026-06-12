import UIKit

@MainActor
final class HapticManager {
    static let shared = HapticManager()
    private let heavy = UIImpactFeedbackGenerator(style: .heavy)
    private let rigid = UIImpactFeedbackGenerator(style: .rigid)
    private let medium = UIImpactFeedbackGenerator(style: .medium)
    private let light = UIImpactFeedbackGenerator(style: .light)
    private let notification = UINotificationFeedbackGenerator()
    private init() {

        heavy.prepare()
        rigid.prepare()
        medium.prepare()
        light.prepare()
        notification.prepare()
    }

    func fireHeavy() {
        heavy.impactOccurred(intensity: 1.0)
        heavy.prepare()
    }

    func fireMetronome() {
        medium.impactOccurred(intensity: 0.4)
        medium.prepare()
    }

    func fireReward() {
        light.impactOccurred(intensity: 0.8)
        light.prepare()
    }

    func fireError() {
        notification.notificationOccurred(.error)
        notification.prepare()
    }

    func fireHeartbeat() {
        rigid.impactOccurred(intensity: 0.6)
        Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(120))
            rigid.impactOccurred(intensity: 1.0)
            rigid.prepare()
        }
    }
}
