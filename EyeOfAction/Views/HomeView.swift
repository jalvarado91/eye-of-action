import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var navigation: NavigationState

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            VStack(spacing: 16) {
                Image(systemName: "figure.stand.line.dotted.figure.stand")
                    .font(.system(size: 64))
                    .foregroundStyle(.primary)

                Text("Eye of Action")
                    .font(.largeTitle.bold())

                Text("Practice figure drawing from 3D models.\nMove your head — look around the pose as if it's real.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }

            Spacer()

            Button {
                navigation.push(.sessionSetup)
            } label: {
                Text("Start Practice")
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
        .navigationBarHidden(true)
    }
}
