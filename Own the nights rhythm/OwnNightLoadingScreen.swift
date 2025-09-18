import SwiftUI

protocol ProgressDisplayable {
    var progressPercentage: Int { get }
}

protocol BackgroundProviding {
    associatedtype BackgroundContent: View
    func makeBackground() -> BackgroundContent
}

// MARK: - Loading Overlay

struct OwnNightLoadingOverlay: View, ProgressDisplayable {
    let progress: Double
    @State private var pulse = false
    var progressPercentage: Int { Int(progress * 100) }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "#1BD8FD"),
                        Color(hex: "#0FC9FA"),
                        Color(hex: "#16213E")
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 32) {
                    Spacer()
                    Text("Loading...")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                        .shadow(radius: 2)
                        .opacity(pulse ? 1.0 : 0.7)
                        .animation(
                            Animation.easeInOut(duration: 1.2).repeatForever(autoreverses: true),
                            value: pulse
                        )
                        .onAppear { pulse = true }

                    OwnNightProgressBar(value: progress)
                        .frame(width: geo.size.width * 0.52, height: 12)
                        .padding(.vertical, 8)

                    Text("\(progressPercentage)%")
                        .font(.system(size: 22, weight: .medium))
                        .foregroundColor(.white)
                        .opacity(0.85)
                    Spacer()
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
    }
}

// MARK: - Gradient Progress Bar

struct OwnNightProgressBar: View {
    let value: Double
    @State private var shimmerOffset: CGFloat = -1.0
    @State private var pulseScale: CGFloat = 1.0

    var body: some View {
        GeometryReader { geometry in
            let width = CGFloat(value) * geometry.size.width
            let height = geometry.size.height

            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "#16213E"),
                                Color(hex: "#1BD8FD").opacity(0.3),
                                Color(hex: "#0FC9FA").opacity(0.2)
                            ]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: height)
                    .shadow(color: Color.black.opacity(0.2), radius: 4, y: 2)

                RoundedRectangle(cornerRadius: height / 2)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "#1BD8FD"),
                                Color(hex: "#0FC9FA"),
                                Color(hex: "#7B68EE")
                            ]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: width, height: height)
                    .scaleEffect(pulseScale)
                    .shadow(color: Color(hex: "#1BD8FD").opacity(0.5), radius: 8, y: 0)

                RoundedRectangle(cornerRadius: height / 2)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.clear,
                                Color.white.opacity(0.7),
                                Color.clear,
                            ]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: width * 0.3, height: height)
                    .offset(x: shimmerOffset * width)
                    .clipped()
                    .frame(width: width, height: height)
            }
            .animation(.easeInOut(duration: 0.3), value: value)
            .onAppear {
                withAnimation(Animation.linear(duration: 2.0).repeatForever(autoreverses: false)) {
                    shimmerOffset = 1.2
                }
                withAnimation(Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                    pulseScale = 1.05
                }
            }
        }
    }
}

// MARK: - Preview

#Preview("Vertical") {
    OwnNightLoadingOverlay(progress: 0.2)
}

#Preview("Horizontal") {
    OwnNightLoadingOverlay(progress: 0.2)
        .previewInterfaceOrientation(.landscapeRight)
}
