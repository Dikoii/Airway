import SwiftUI
import UIKit



struct AssetImage: View {
    let name: String

    var body: some View {
        if let img = Self.load(name) {
            Image(uiImage: img)
                .resizable()
                .aspectRatio(contentMode: .fit)
        } else {
            Rectangle()
                .fill(Color.red.opacity(0.3))
                .overlay(Text("img:\(name)").font(.caption2).foregroundStyle(.white))
        }
    }

    static func load(_ name: String) -> UIImage? {
        let filename = "\(name).png"
        let bp = Bundle.main.bundlePath
        if let enumerator = FileManager.default.enumerator(atPath: bp) {
            for case let path as String in enumerator {
                if (path as NSString).lastPathComponent == filename {
                    let full = (bp as NSString).appendingPathComponent(path)
                    if let img = UIImage(contentsOfFile: full) { return img }
                }
            }
        }
        if let url = Bundle.main.url(forResource: name, withExtension: "png", subdirectory: "Asset"),
           let data = try? Data(contentsOf: url) { return UIImage(data: data) }
        if let url = Bundle.main.url(forResource: name, withExtension: "png"),
           let data = try? Data(contentsOf: url) { return UIImage(data: data) }
        return UIImage(named: name)
    }
}



struct FeedingView: View {
    let viewModel: GameViewModel

    @State private var frameIndex = 0
    @State private var isAnimating = false

    private let frames = ["Incident1", "Incident2", "Incident3", "Incident4", "Incident5", "Incident6", "Incident7"]

    var body: some View {
        ZStack {

            Color.appYellow.ignoresSafeArea()

            VStack(spacing: 0) {

                Spacer()

                ZStack {
                    ForEach(frames.indices, id: \.self) { i in
                        AssetImage(name: frames[i])
                            .accessibilityHidden(true)
                            .scaledToFit()
                            .frame(maxWidth: 500)
                            .opacity(i == frameIndex ? 1 : 0)
                            .animation(.easeInOut(duration: 0.25), value: frameIndex)
                    }
                }

                Spacer()

                Text("Tap anywhere to feed")
                    .font(.headline)
                    .foregroundColor(Color.appNavy)
                    .padding(.bottom, 50)
                    .opacity(isAnimating || frameIndex > 0 ? 0 : 1)
                    .animation(
                        isAnimating ? .easeOut(duration: 0.2) :
                            .easeInOut(duration: 1.2).repeatForever(autoreverses: true),
                        value: isAnimating
                    )
            }

            if !isAnimating && frameIndex == 0 {
                Color.white.opacity(0.001)
                    .ignoresSafeArea()
                    .accessibilityLabel("Feed the baby")
                    .accessibilityHint("Double tap anywhere to start feeding the baby")
                    .accessibilityAddTraits(.isButton)
                    .onTapGesture { executeEmergencyWave() }
            }
        }
    }

    func executeEmergencyWave() {
        isAnimating = true

        Task { @MainActor in

            viewModel.feedingTap()
            viewModel.feedingTap()

            withAnimation(.easeInOut(duration: 0.4)) { frameIndex = 1 }
            try? await Task.sleep(for: .milliseconds(600))

            withAnimation(.easeInOut(duration: 0.4)) { frameIndex = 2 }
            try? await Task.sleep(for: .milliseconds(550))

            withAnimation(.easeInOut(duration: 0.4)) { frameIndex = 3 }
            try? await Task.sleep(for: .milliseconds(500))

            withAnimation(.easeInOut(duration: 0.4)) { frameIndex = 4 }
            try? await Task.sleep(for: .milliseconds(450))

            withAnimation(.easeInOut(duration: 0.4)) { frameIndex = 5 }
            try? await Task.sleep(for: .milliseconds(400))

            withAnimation(.easeInOut(duration: 0.6)) { frameIndex = 6 }
            try? await Task.sleep(for: .milliseconds(800))

            viewModel.feedingTap()
        }
    }
}

struct ChokeView: View {
    @State private var fadeToBlack = false

    var body: some View {
        ZStack {
            Color.appYellow.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()
                ZStack {
                    AssetImage(name: "Incident7")
                        .accessibilityHidden(true)
                        .scaledToFit()
                        .frame(maxWidth: 500)
                }
                Spacer()
                Text("Tap anywhere to feed")
                    .font(.headline)
                    .foregroundColor(Color.appNavy)
                    .padding(.bottom, 50)
                    .opacity(0)
            }

            Color.black.ignoresSafeArea()
                .opacity(fadeToBlack ? 1 : 0)
        }
        .onAppear {
            withAnimation(.easeIn(duration: 2.0)) {
                fadeToBlack = true
            }
        }
    }
}

struct SilenceView: View {
    @State private var showText = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if showText {
                Text("The crying stopped")
                    .font(.largeTitle).fontWeight(.bold)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .transition(.opacity)
            }
        }
        .onAppear {
            if UIAccessibility.isReduceMotionEnabled { showText = true } else {
                withAnimation(.easeIn(duration: 1.5).delay(0.5)) { showText = true }
            }
        }
    }
}

struct RealizationView: View {
    let viewModel: GameViewModel
    @State private var showText   = false
    @State private var showButton = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    var body: some View {
        ZStack {
            Color.appNavyMedium.ignoresSafeArea()

            AssetImage(name: "Shocking")
                .accessibilityHidden(true)
                .scaledToFit()
                .frame(maxWidth: .infinity)

            VStack {
                Text("The baby is choking")
                    .font(.largeTitle).fontWeight(.bold)
                    .foregroundStyle(.white.opacity(showText ? 1 : 0))
                    .frame(maxWidth: .infinity, alignment: .center)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .padding(.top, 24)
                    .animation(reduceMotion ? nil : .easeIn(duration: 1.2), value: showText)

                Text("Call 911 / 112 and Save the baby now")
                    .font(.headline)
                    .foregroundStyle(Color.appRedLight.opacity(showText ? 1 : 0))
                    .frame(maxWidth: .infinity, alignment: .center)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .padding(.top, 6)
                    .animation(reduceMotion ? nil : .easeIn(duration: 1.0).delay(0.4), value: showText)

                Spacer()
            }

            VStack {
                Spacer()
                Button {
                    viewModel.beginRescue()
                } label: {
                    Text("Save The Baby Now")
                        .font(.headline)
                        .foregroundStyle(Color.appNavyMedium)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .background(.white, in: RoundedRectangle(cornerRadius: 14))
                }
                .accessibilityLabel("Save the baby now")
                .accessibilityHint("Starts the rescue instruction sequence")
                .padding(.horizontal, 30)
                .padding(.bottom, 50)
                .opacity(showButton ? 1 : 0)
                .animation(reduceMotion ? nil : .easeOut(duration: 0.8), value: showButton)
            }
        }
        .onAppear {
            if reduceMotion {
                showText = true
                showButton = true
            } else {
                withAnimation(.easeIn(duration: 1.2).delay(0.4)) { showText = true }
                withAnimation(.easeOut(duration: 0.8).delay(2.0)) { showButton = true }
            }
        }
    }
}

