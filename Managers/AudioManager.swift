import AVFoundation

@MainActor
final class AudioManager {
    static let shared = AudioManager()
    private var heartbeatPlayer: AVAudioPlayer?
    private var cooPlayer: AVAudioPlayer?
    private var gaspPlayer: AVAudioPlayer?
    private var cryPlayer: AVAudioPlayer?
    private var laughPlayer: AVAudioPlayer?
    private var heartbeatTimer: Timer?
    private var isWarmedUp = false
    private init() {}

    func warmUp() {
        guard !isWarmedUp else { return }

        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Audio session error: \(error)")
        }

        heartbeatPlayer = loadPlayer(resource: "heartbeat", ext: "mp3", loops: -1, volume: 0.9)
        cryPlayer = loadPlayer(resource: "baby-crying-sound", ext: "mp3", loops: -1, volume: 0.7)
        laughPlayer = loadPlayer(resource: "baby-laughing", ext: "mp3", loops: -1, volume: 0.8)
        isWarmedUp = true
    }
    private func loadPlayer(resource: String, ext: String, loops: Int, volume: Float) -> AVAudioPlayer? {
        guard let url = Bundle.main.url(forResource: resource, withExtension: ext) else {
            print("[AudioManager] \(resource).\(ext) not in bundle — haptic-only for this cue.")
            return nil
        }
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.numberOfLoops = loops
            player.volume = volume
            player.prepareToPlay()
            return player
        } catch {
            return nil
        }
    }

    func playCoo() {
        cooPlayer?.currentTime = 0
        cooPlayer?.play()
    }

    func playGasp() {
        gaspPlayer?.currentTime = 0
        gaspPlayer?.play()
    }

    func playCry() {
        cryPlayer?.play()
    }

    func stopCry() {
        cryPlayer?.stop()
        cryPlayer?.currentTime = 0
    }

    func playLaugh() {
        laughPlayer?.play()
    }

    func stopLaugh() {
        laughPlayer?.stop()
        laughPlayer?.currentTime = 0
    }

    func playHeartbeat() {
        heartbeatPlayer?.play()
        heartbeatTimer?.invalidate()
        heartbeatTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
            Task { @MainActor in
                HapticManager.shared.fireHeartbeat()
            }
        }
    }

    func stopHeartbeat() {
        heartbeatPlayer?.stop()
        heartbeatPlayer?.currentTime = 0
        heartbeatTimer?.invalidate()
        heartbeatTimer = nil
    }
}
