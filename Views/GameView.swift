import SwiftUI
import UIKit

struct GameView: View {
    @State private var viewModel = GameViewModel()

    var body: some View {
        ZStack {
            Group {
                switch viewModel.state {

                case .intro:
                    IntroView {
                        AudioManager.shared.playCry()
                        viewModel.state = .feeding(tap: 1)
                    }
                    .transition(.opacity)

                case .feeding:
                    FeedingView(viewModel: viewModel)
                        .transition(.opacity)

                case .choke:
                    ChokeView()
                        .transition(.opacity)
                case .silence:
                    SilenceView()
                        .transition(.opacity)
                case .realization:
                    RealizationView(viewModel: viewModel)
                        .transition(.opacity)

                case .instructBackBlows:
                    ZStack {
                        BackBlowsView(viewModel: viewModel)
                            .blur(radius: 14)
                            .allowsHitTesting(false)

                        Color.black.opacity(0.4)
                            .ignoresSafeArea()

                        InstructBackBlowsView(viewModel: viewModel)
                            .transition(
                                .move(edge: .bottom)
                                .combined(with: .opacity)
                            )
                    }
                    .transition(.opacity)

                case .tiltDown:
                    TiltDownView(viewModel: viewModel)
                        .transition(.opacity)
                case .backBlows:
                    BackBlowsView(viewModel: viewModel)
                        .transition(.opacity)

                case .instructChestThrusts:
                    ZStack {
                        ChestThrustsView(viewModel: viewModel)
                            .blur(radius: 14)
                            .allowsHitTesting(false)

                        Color.black.opacity(0.4)
                            .ignoresSafeArea()

                        InstructChestThrustsView(viewModel: viewModel)
                            .transition(
                                .move(edge: .bottom)
                                .combined(with: .opacity)
                            )
                    }
                    .transition(.opacity)

                case .chestThrusts:
                    ChestThrustsView(viewModel: viewModel)
                        .transition(.opacity)

                case .cleared:
                    ClearedView(viewModel: viewModel)
                        .transition(.opacity)
                case .debrief:
                    DebriefView(viewModel: viewModel)
                        .transition(.opacity)
                }
            }

            .animation(.easeInOut(duration: 0.65), value: viewModel.state)
        }
    }
}

struct InstructBackBlowsView: View {
    let viewModel: GameViewModel
    @State private var showButton = false
    @State private var frameIndex = 0

    private let frames = ["Instruction1_1", "Instruction1_2", "Instruction1_3",
                          "Instruction1_4", "Instruction1_5"]
    private let timer = Timer.publish(every: 0.7, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {

            Color.appDarkSurface.ignoresSafeArea()
            AssetImage(name: "BackBlowsAction")
                .accessibilityHidden(true)
                .frame(maxWidth: .infinity)
                .ignoresSafeArea()
                .opacity(0.15)
                .allowsHitTesting(false)

            VStack(spacing: 0) {

                ZStack {
                    ForEach(frames.indices, id: \.self) { i in
                        AssetImage(name: frames[i])
                            .accessibilityHidden(true)
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                            .opacity(i == frameIndex ? 1 : 0)
                            .animation(.easeInOut(duration: 0.25), value: frameIndex)
                    }
                }
                .padding(.top, 28)
                .padding(.horizontal, 24)

                VStack(spacing: 6) {
                    Text("Angle head below chest and support the jaw")
                        .font(.title3).fontWeight(.semibold)
                        .foregroundStyle(.black)
                        .multilineTextAlignment(.center)
                        .accessibilityLabel("Angle head below chest and support the jaw")
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)

                Button {
                    viewModel.beginBackBlows()
                } label: {
                    Text("I understand")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.appNavy, in: RoundedRectangle(cornerRadius: 12))
                }
                .accessibilityLabel("I understand")
                .accessibilityHint("Starts the back blows sequence")
                .padding(.horizontal, 24)
                .opacity(showButton ? 1 : 0)
                .animation(.spring(response: 0.4), value: showButton)
                .padding(.top, 20)
                .padding(.bottom, 28)
            }
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 36, style: .continuous))
            .shadow(color: .black.opacity(0.40), radius: 40, y: 16)
            .padding(.horizontal, 32)
        }
        .onReceive(timer) { _ in
            frameIndex = (frameIndex + 1) % frames.count
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                withAnimation(.spring(response: 0.4)) { showButton = true }
            }
        }
    }
}

struct InstructChestThrustsView: View {
    let viewModel: GameViewModel
    @State private var showButton = false
    @State private var frameIndex = 0

    private let frames = ["Instruction2_1", "Instruction2_2", "Instruction2_3"]
    private let timer = Timer.publish(every: 0.7, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {

            Color.appDarkSurface.ignoresSafeArea()
            AssetImage(name: "FingerThrust")
                .accessibilityHidden(true)
                .frame(maxWidth: .infinity)
                .ignoresSafeArea()
                .opacity(0.15)
                .allowsHitTesting(false)

            VStack(spacing: 0) {

                ZStack {
                    ForEach(frames.indices, id: \.self) { i in
                        AssetImage(name: frames[i])
                            .accessibilityHidden(true)
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                            .opacity(i == frameIndex ? 1 : 0)
                            .animation(.easeInOut(duration: 0.25), value: frameIndex)
                    }
                }
                .padding(.top, 28)
                .padding(.horizontal, 24)

                VStack(spacing: 6) {
                    Text("Pushing down two fingers on the center of the chest")
                        .font(.title3).fontWeight(.semibold)
                        .foregroundStyle(.black)
                        .multilineTextAlignment(.center)
                        .accessibilityLabel("Pushing down two fingers on the center of the chest")
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)

                Button {
                    viewModel.beginChestThrusts()
                } label: {
                    Text("I understand")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.appNavy, in: RoundedRectangle(cornerRadius: 12))
                }
                .accessibilityLabel("I understand")
                .accessibilityHint("Starts the back blows sequence")
                .padding(.horizontal, 24)
                .opacity(showButton ? 1 : 0)
                .animation(.spring(response: 0.4), value: showButton)
                .padding(.top, 20)
                .padding(.bottom, 28)
            }
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 36, style: .continuous))
            .shadow(color: .black.opacity(0.40), radius: 40, y: 16)
            .padding(.horizontal, 32)
        }
        .onReceive(timer) { _ in
            frameIndex = (frameIndex + 1) % frames.count
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                withAnimation(.spring(response: 0.4)) { showButton = true }
            }
        }
    }
}



struct Flipbook: View {
    let frames: [String]
    let trigger: Int

    private var frameIndex: Int { trigger % max(frames.count, 1) }

    var body: some View {
        AssetImage(name: frames[frameIndex])
            .accessibilityHidden(true)
    }
}

struct TiltDownView: View {
    let viewModel: GameViewModel

    var body: some View {
        ZStack {
            Color.appNavy.ignoresSafeArea()

            AssetImage(name: "BackBlowsAction")
                .accessibilityHidden(true)
                .frame(maxWidth: .infinity)
                .ignoresSafeArea()
                .opacity(0.6)
                .allowsHitTesting(false)

            VStack(spacing: 20) {

                VStack(spacing: 8) {
                    Text("Head lower than the chest.")
                        .font(.title).fontWeight(.bold)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                        .padding(.top, 24)

                    Text("Tilt your phone downward.")
                        .font(.body)
                        .foregroundStyle(.white.opacity(0.8))
                        .frame(maxWidth: .infinity, alignment: .center)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                    Spacer()
                }

            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Tilt your phone downward instruction")
        .accessibilityHint("Tilt the top of your device downwards so the baby's head is lower than its chest")
    }
}

struct BackBlowsView: View {
    let viewModel: GameViewModel
    @State private var pulse = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    private var count: Int {
        if case .backBlows(let c) = viewModel.state { return c }
        return 0
    }

    var body: some View {
        ZStack {
            Color.appNavy.ignoresSafeArea()

            AssetImage(name: "BackBlowsAction")
                .accessibilityHidden(true)
                .frame(maxWidth: .infinity)
                .ignoresSafeArea()
                .opacity(0.6)
                .allowsHitTesting(false)

            GeometryReader { geo in

                VStack {
                    Text("Deliver 5 firm back blows between shoulder blades")
                        .font(.title).fontWeight(.bold)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                        .padding(.top, 24)
                        .accessibilityLabel("Deliver 5 firm back blows between shoulder blades")
                    Spacer()
                }

                let targetY = geo.size.height * 0.5
                ZStack {
                    Circle()
                        .stroke(Color.red.opacity(pulse ? 0.20 : 0.07), lineWidth: 2)
                        .frame(width: 110, height: 110)
                        .scaleEffect(pulse && !reduceMotion ? 1.12 : 1.0)
                        .animation(reduceMotion ? nil : .easeInOut(duration: 0.7).repeatForever(autoreverses: true), value: pulse)

                    Circle()
                        .fill(Color.red.opacity(viewModel.strikeFlash ? 0.75 : 0.40))
                        .frame(width: 44, height: 44)
                        .scaleEffect(viewModel.strikeFlash ? 1.2 : 1.0)
                        .animation(.easeOut(duration: 0.15), value: viewModel.strikeFlash)
                }
                .frame(width: geo.size.width)
                .position(x: geo.size.width / 2, y: targetY)

                Text("\(count) / 5")
                    .font(.title2).fontWeight(.bold)
                    .foregroundStyle(.white)
                    .contentTransition(.numericText())
                    .animation(.snappy(duration: 0.2), value: count)
                    .frame(width: geo.size.width)
                    .position(x: geo.size.width / 2, y: geo.size.height * 0.82)

                VStack(spacing: 8) {
                    Spacer()
                    Text("STRIKE USING HEEL OF YOUR HAND")
                        .font(.footnote).fontWeight(.semibold)
                        .foregroundStyle(.white.opacity(0.5))
                        .padding(.bottom, 80)
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
        .onAppear { pulse = true }
    }
}

struct ChestThrustsView: View {
    let viewModel: GameViewModel
    @State private var pulse = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    private var count: Int {
        if case .chestThrusts(let c) = viewModel.state { return c }
        return 0
    }

    var body: some View {
        ZStack {
            (viewModel.tapRejected ? Color.appNavyError : Color.appNavy)
                .ignoresSafeArea()
                .animation(.easeOut(duration: 0.15), value: viewModel.tapRejected)
            
            AssetImage(name: "FingerThrust")
                .accessibilityHidden(true)
                .frame(maxWidth: .infinity)
                .ignoresSafeArea()
                .opacity(0.6)
                .allowsHitTesting(false)
            
            GeometryReader { geo in
                
                VStack {
                    Text("Deliver 5 chest thrusts.")
                        .font(.title).fontWeight(.bold)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                        .padding(.top, 24)
                        .accessibilityLabel("Deliver 5 chest thrusts")
                    Spacer()
                }
                
                let targetY = geo.size.height * 0.48
                
                ZStack {
                    Circle()
                        .stroke(Color.red.opacity(pulse ? 0.20 : 0.07), lineWidth: 2)
                        .frame(width: 110, height: 110)
                        .scaleEffect(pulse && !reduceMotion ? 1.12 : 1.0)
                        .animation(reduceMotion ? nil : .easeInOut(duration: 0.6).repeatForever(autoreverses: true), value: pulse)
                    
                    Circle()
                        .fill(Color.red.opacity(viewModel.metronomeFlash ? 0.75 : 0.40))
                        .frame(width: 44, height: 44)
                        .scaleEffect(viewModel.metronomeFlash ? 1.2 : 1.0)
                        .animation(.easeOut(duration: 0.15), value: viewModel.metronomeFlash)
                }
                .frame(width: geo.size.width)
                .position(x: geo.size.width / 2, y: targetY)
                
                Text("\(count) / 5")
                    .font(.title2).fontWeight(.bold)
                    .foregroundStyle(.white)
                    .contentTransition(.numericText())
                    .animation(.snappy(duration: 0.2), value: count)
                    .frame(width: geo.size.width)
                    .position(x: geo.size.width / 2, y: geo.size.height * 0.82)
                
                VStack(spacing: 8) {
                    Spacer()
                    Text("PRESS USING TWO FINGERS")
                        .font(.footnote).fontWeight(.semibold)
                        .foregroundStyle(.white.opacity(0.5))
                        .padding(.bottom, 80)
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Deliver chest thrusts")
        .accessibilityHint("Double tap the screen repeatedly using two fingers in rhythm with the beat")
        .overlay {
            TouchDetectorView {
                viewModel.registerTap()
            }
        }
        .onAppear { pulse = true }
    }
}

struct ClearedView: View {
    let viewModel: GameViewModel
    @State private var showText     = false
    @State private var showButton   = false
    @State private var roomAppears  = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    var body: some View {
        ZStack {

            (roomAppears
                ? Color.appCream
                : Color.appDarkVoid)
                .ignoresSafeArea()
                .animation(reduceMotion ? nil : .easeIn(duration: 2.0), value: roomAppears)

            VStack {
                Spacer()
                AssetImage(name: "SuccessAction")
                    .accessibilityLabel("Baby looking happy and breathing normally")
                    .frame(maxWidth: 340, maxHeight: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .opacity(roomAppears ? 1 : 0)
                    .scaleEffect(roomAppears && !reduceMotion ? 1 : 0.92)
                    .animation(reduceMotion ? nil : .spring(response: 1.2, dampingFraction: 0.7).delay(0.5), value: roomAppears)
                Spacer()
            }

            VStack {
                Text("Airway cleared")
                    .font(.largeTitle).fontWeight(.bold)
                    .foregroundStyle(Color.appNavy.opacity(showText ? 1 : 0))
                    .frame(maxWidth: .infinity, alignment: .center)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .padding(.top, 24)
                    .animation(reduceMotion ? nil : .easeIn(duration: 1.5).delay(1.0), value: showText)
                    .accessibilityLabel("Airway cleared")
                Text("If the baby become unresponsive, begin CPR immediately. Call 911 / 112")
                    .font(.callout).fontWeight(.semibold)
                    .foregroundStyle(Color.appRedLight.opacity(showText ? 1 : 0))
                    .frame(maxWidth: .infinity, alignment: .center)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .padding(.top, 8)
                    .animation(reduceMotion ? nil : .easeIn(duration: 1.5).delay(2.0), value: showText)
                    .accessibilityLabel("If the baby become unresponsive, begin CPR immediately. Call 911 or 112")
                Spacer()
            }

            VStack {
                Spacer()
                Button {
                    viewModel.state = .debrief
                } label: {
                    Text("Next")
                        .font(.headline)
                        .foregroundStyle(Color.appCream)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .background(Color.appNavy, in: RoundedRectangle(cornerRadius: 14))
                }
                .accessibilityLabel("Next")
                .accessibilityHint("Proceed to the debrief screen")
                .padding(.horizontal, 30)
                .padding(.bottom, 50)
                .opacity(showButton ? 1 : 0)
                .animation(reduceMotion ? nil : .easeOut(duration: 0.8).delay(2.5), value: showButton)
            }
        }
        .onAppear {
            roomAppears = true
            showText = true
            showButton = true
        }
    }
}

struct DebriefView: View {
    let viewModel: GameViewModel
    @State private var showContent = false
    @State private var showButton = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    var body: some View {
        ZStack {
            Color.appCream.ignoresSafeArea()

            VStack(spacing: 36) {
                Spacer()

                VStack(spacing: 36) {
                    Text("More than 12,000 children are treated\nfor choking every year.")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.black.opacity(0.6))
                        .accessibilityLabel("More than 12,000 children are treated for choking every year.")

                    Text("What you just practiced is\nthe protocol that saves them.")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.black.opacity(0.8))
                        .accessibilityLabel("What you just practiced is the protocol that saves them.")
                }
                .opacity(showContent ? 1 : 0)
                .offset(y: showContent && !reduceMotion ? 0 : 20)
                .animation(reduceMotion ? nil : .easeOut(duration: 1.0), value: showContent)

                Spacer()

                    Button {
                        viewModel.reset()
                    } label: {
                        Text("Finish")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(.black, in: RoundedRectangle(cornerRadius: 14))
                    }
                .accessibilityLabel("Finish")
                .accessibilityHint("Returns to the start of the app")
                .padding(.horizontal, 40)
                .padding(.bottom, 60)
                .opacity(showButton ? 1 : 0)
                .animation(reduceMotion ? nil : .easeOut(duration: 0.8).delay(0.3), value: showButton)
            }
        }
        .onAppear {
            if reduceMotion {
                showContent = true
                showButton = true
            } else {
                withAnimation { showContent = true }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                    withAnimation { showButton = true }
                }
            }
        }
    }
}

struct TouchDetectorView: UIViewRepresentable {
    let onTouch: () -> Void

    func makeUIView(context: Context) -> TouchPassthroughView {
        let view = TouchPassthroughView()
        view.onTouch = onTouch
        view.backgroundColor = .clear
        return view
    }

    func updateUIView(_ uiView: TouchPassthroughView, context: Context) {
        uiView.onTouch = onTouch
    }
}

class TouchPassthroughView: UIView {
    var onTouch: (() -> Void)?
    private var isTouchActive = false

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        guard !isTouchActive else { return }
        isTouchActive = true
        onTouch?()
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        isTouchActive = false
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesCancelled(touches, with: event)
        isTouchActive = false
    }
}
