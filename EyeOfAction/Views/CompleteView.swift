import SwiftUI

struct CompleteView: View {
    let result: SessionResult
    @EnvironmentObject private var navigation: NavigationState

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            VStack(spacing: 20) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 72))
                    .foregroundStyle(Color.accentColor)

                Text("Session Complete")
                    .font(.largeTitle.bold())

                Text("Nice work.")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(spacing: 1) {
                StatRow(label: "Poses drawn", value: "\(result.posesCompleted)")
                    .padding()
                    .background(Color(.secondarySystemBackground))

                Divider()

                StatRow(label: "Total time", value: result.formattedDuration)
                    .padding()
                    .background(Color(.secondarySystemBackground))
            }
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding(.horizontal, 32)

            Spacer()

            VStack(spacing: 12) {
                Button {
                    // Replace the complete view + practice view with a fresh setup
                    navigation.popToRoot()
                    navigation.push(.sessionSetup)
                } label: {
                    Text("Practice Again")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.accentColor)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                Button {
                    navigation.popToRoot()
                } label: {
                    Text("Home")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.vertical, 8)
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 48)
        }
        .navigationBarBackButtonHidden()
    }
}

private struct StatRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.semibold)
                .monospacedDigit()
        }
    }
}
