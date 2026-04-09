import SwiftUI

struct SessionSetupView: View {
    @EnvironmentObject private var navigation: NavigationState
    @State private var selectedDuration: SessionDuration = .oneMinute

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            VStack(alignment: .leading, spacing: 32) {
                // Duration picker
                VStack(alignment: .leading, spacing: 12) {
                    Text("Pose Duration")
                        .font(.headline)
                        .padding(.horizontal)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(SessionDuration.allCases) { duration in
                                Button {
                                    selectedDuration = duration
                                } label: {
                                    Text(duration.label)
                                        .font(.subheadline.weight(.medium))
                                        .padding(.horizontal, 20)
                                        .padding(.vertical, 12)
                                        .background(
                                            selectedDuration == duration
                                                ? Color.accentColor
                                                : Color(.secondarySystemBackground)
                                        )
                                        .foregroundStyle(
                                            selectedDuration == duration ? .white : .primary
                                        )
                                        .clipShape(Capsule())
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }

                // Category (figures only for now)
                VStack(alignment: .leading, spacing: 12) {
                    Text("Category")
                        .font(.headline)
                        .padding(.horizontal)

                    HStack {
                        Label("Figures", systemImage: "figure.stand")
                            .font(.subheadline)
                        Spacer()
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(Color.accentColor)
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)
                }

                // Session info
                HStack {
                    Image(systemName: "info.circle")
                        .foregroundStyle(.secondary)
                    Text("\(allPoses.count) poses, \(selectedDuration.label) each")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal)
            }

            Spacer()

            Button {
                navigation.push(.practice(config: SessionConfig(duration: selectedDuration.seconds)))
            } label: {
                Text("Begin Session")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 48)
        }
        .navigationTitle("Session Setup")
        .navigationBarTitleDisplayMode(.inline)
    }
}
