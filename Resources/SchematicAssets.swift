import SwiftUI

struct ProneSchematic: View {
    var targetPulse: Bool = false
    var ghostMode: Bool = false
    @State private var breathing = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion
    private let targetX: CGFloat = 0.44
    private let targetY: CGFloat = 0.40
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {

                Path { p in
                    p.move(to: pt(0.10, 0.75, w, h))
                    p.addQuadCurve(to: pt(0.88, 0.28, w, h),
                                   control: pt(0.50, 0.48, w, h))
                }
                .stroke(.white.opacity(0.2),
                        style: StrokeStyle(lineWidth: 10, lineCap: .round))

                Path { p in
                    p.move(to: pt(0.12, 0.74, w, h))
                    p.addQuadCurve(to: pt(0.08, 0.63, w, h),
                                   control: pt(0.06, 0.70, w, h))
                    p.addQuadCurve(to: pt(0.18, 0.58, w, h),
                                   control: pt(0.10, 0.57, w, h))
                }
                .stroke(.white.opacity(0.35),
                        style: StrokeStyle(lineWidth: 2.5, lineCap: .round, lineJoin: .round))

                Path { p in
                    p.move(to: pt(0.20, 0.66, w, h))

                    p.addQuadCurve(to: pt(0.18, 0.55, w, h),
                                   control: pt(0.14, 0.59, w, h))

                    p.addQuadCurve(to: pt(0.28, 0.50, w, h),
                                   control: pt(0.24, 0.51, w, h))

                    p.addQuadCurve(to: pt(0.50, 0.37, w, h),
                                   control: pt(0.38, 0.42, w, h))

                    p.addQuadCurve(to: pt(0.66, 0.30, w, h),
                                   control: pt(0.58, 0.33, w, h))

                    p.addQuadCurve(to: pt(0.72, 0.28, w, h),
                                   control: pt(0.70, 0.28, w, h))

                    p.addQuadCurve(to: pt(0.76, 0.36, w, h),
                                   control: pt(0.76, 0.30, w, h))

                    p.addQuadCurve(to: pt(0.80, 0.50, w, h),
                                   control: pt(0.78, 0.43, w, h))

                    p.addQuadCurve(to: pt(0.78, 0.58, w, h),
                                   control: pt(0.82, 0.55, w, h))
                }
                .stroke(.white,
                        style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))

                Path { p in
                    p.move(to: pt(0.24, 0.68, w, h))
                    p.addQuadCurve(to: pt(0.70, 0.36, w, h),
                                   control: pt(0.46, 0.52, w, h))
                }
                .stroke(.white.opacity(0.3),
                        style: StrokeStyle(lineWidth: 2, lineCap: .round))

                if !ghostMode {
                    Circle()
                        .fill(Color.cyan.opacity(0.3))
                        .frame(width: 50, height: 50)
                        .blur(radius: 12)
                        .scaleEffect(targetPulse && !reduceMotion ? 1.6 : (breathing && !reduceMotion ? 1.05 : 0.95))
                        .position(x: targetX * w, y: targetY * h)
                    Circle()
                        .fill(Color.cyan.opacity(0.7))
                        .frame(width: 20, height: 20)
                        .blur(radius: 3)
                        .scaleEffect(targetPulse ? 1.3 : 1.0)
                        .position(x: targetX * w, y: targetY * h)
                    Text("BETWEEN\nSHOULDER BLADES")
                        .font(.caption2).fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.cyan.opacity(0.6))
                        .position(x: targetX * w, y: (targetY + 0.12) * h)
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .opacity(ghostMode ? 0.08 : 1.0)
        .animation(reduceMotion ? nil : .easeOut(duration: 0.15), value: targetPulse)
        .onAppear {
            withAnimation(reduceMotion ? nil : .easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                breathing = true
            }
        }
    }
    private func pt(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> CGPoint {
        CGPoint(x: x * w, y: y * h)
    }
}

struct SupineSchematic: View {
    var targetPulse: Bool = false
    var ghostMode: Bool = false
    @State private var breathing = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion
    private let targetY: CGFloat = 0.48
    private let dot1X: CGFloat = 0.43
    private let dot2X: CGFloat = 0.47
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {

                Path { p in
                    p.move(to: pt(0.08, 0.62, w, h))
                    p.addQuadCurve(to: pt(0.90, 0.58, w, h),
                                   control: pt(0.50, 0.62, w, h))
                }
                .stroke(.white.opacity(0.2),
                        style: StrokeStyle(lineWidth: 10, lineCap: .round))

                Path { p in
                    p.move(to: pt(0.10, 0.60, w, h))
                    p.addQuadCurve(to: pt(0.12, 0.50, w, h),
                                   control: pt(0.06, 0.54, w, h))
                    p.addQuadCurve(to: pt(0.18, 0.52, w, h),
                                   control: pt(0.14, 0.48, w, h))
                }
                .stroke(.white.opacity(0.35),
                        style: StrokeStyle(lineWidth: 2.5, lineCap: .round, lineJoin: .round))

                Path { p in

                    p.move(to: pt(0.16, 0.52, w, h))
                    p.addQuadCurve(to: pt(0.20, 0.42, w, h),
                                   control: pt(0.14, 0.43, w, h))

                    p.addQuadCurve(to: pt(0.25, 0.48, w, h),
                                   control: pt(0.24, 0.42, w, h))

                    p.addLine(to: pt(0.28, 0.48, w, h))

                    p.addQuadCurve(to: pt(0.38, 0.44, w, h),
                                   control: pt(0.32, 0.44, w, h))

                    p.addQuadCurve(to: pt(0.54, 0.44, w, h),
                                   control: pt(0.46, 0.42, w, h))

                    p.addQuadCurve(to: pt(0.64, 0.46, w, h),
                                   control: pt(0.60, 0.44, w, h))

                    p.addQuadCurve(to: pt(0.72, 0.50, w, h),
                                   control: pt(0.68, 0.48, w, h))

                    p.addQuadCurve(to: pt(0.80, 0.52, w, h),
                                   control: pt(0.76, 0.50, w, h))

                    p.addQuadCurve(to: pt(0.86, 0.56, w, h),
                                   control: pt(0.84, 0.54, w, h))
                }
                .stroke(.white,
                        style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))

                Path { p in
                    p.move(to: pt(0.20, 0.56, w, h))
                    p.addQuadCurve(to: pt(0.78, 0.56, w, h),
                                   control: pt(0.50, 0.58, w, h))
                }
                .stroke(.white.opacity(0.3),
                        style: StrokeStyle(lineWidth: 2, lineCap: .round))

                if !ghostMode {
                    Path { p in
                        p.move(to: pt(0.34, 0.46, w, h))
                        p.addLine(to: pt(0.54, 0.46, w, h))
                    }
                    .stroke(.white.opacity(0.4),
                            style: StrokeStyle(lineWidth: 1.5, lineCap: .round, dash: [5, 4]))
                }

                if !ghostMode {
                    Path { p in
                        p.move(to: pt(0.42, 0.32, w, h))
                        p.addLine(to: pt(dot1X, targetY, w, h))
                        p.move(to: pt(0.48, 0.32, w, h))
                        p.addLine(to: pt(dot2X, targetY, w, h))
                    }
                    .stroke(.cyan.opacity(0.3),
                            style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
                }

                if !ghostMode {
                    ForEach([dot1X, dot2X], id: \.self) { dx in
                        Circle()
                            .fill(Color.cyan.opacity(0.7))
                            .frame(width: 14, height: 14)
                            .blur(radius: targetPulse && !reduceMotion ? 6 : 2)
                            .scaleEffect(targetPulse && !reduceMotion ? 1.4 : (breathing && !reduceMotion ? 1.05 : 0.95))
                            .position(x: dx * w, y: targetY * h)
                    }
                    Text("STERNUM — BELOW NIPPLE LINE")
                        .font(.caption2).fontWeight(.bold)
                        .foregroundStyle(.cyan.opacity(0.5))
                        .position(x: 0.45 * w, y: (targetY + 0.10) * h)
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .opacity(ghostMode ? 0.06 : 1.0)
        .animation(reduceMotion ? nil : .easeOut(duration: 0.15), value: targetPulse)
        .onAppear {
            withAnimation(reduceMotion ? nil : .easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                breathing = true
            }
        }
    }
    private func pt(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> CGPoint {
        CGPoint(x: x * w, y: y * h)
    }
}
