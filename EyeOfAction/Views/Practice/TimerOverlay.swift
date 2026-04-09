import SwiftUI

struct TimerOverlay: View {
    let secondsRemaining: Int
    let duration: Int
    let poseNumber: Int
    let totalPoses: Int

    private var progress: Double {
        guard duration > 0 else { return 1 }
        return Double(secondsRemaining) / Double(duration)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(timeString)
                    .font(.system(size: 52, weight: .thin, design: .monospaced))
                    .foregroundStyle(.white)
                    .contentTransition(.numericText())

                Spacer()

                Text("Pose \(poseNumber) / \(totalPoses)")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.55))
                    .monospacedDigit()
            }
            .padding(.horizontal, 24)

            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color.white.opacity(0.15))
                    Rectangle()
                        .fill(Color.white.opacity(0.75))
                        .frame(width: geo.size.width * progress)
                        .animation(.linear(duration: 1), value: progress)
                }
                .clipShape(Capsule())
            }
            .frame(height: 3)
            .padding(.horizontal, 24)
        }
    }

    private var timeString: String {
        let m = secondsRemaining / 60
        let s = secondsRemaining % 60
        return m > 0
            ? "\(m):\(String(format: "%02d", s))"
            : "\(s)s"
    }
}
