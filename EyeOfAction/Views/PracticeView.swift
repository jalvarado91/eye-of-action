import SwiftUI

struct PracticeView: View {
    let config: SessionConfig

    @StateObject private var sessionVM: SessionViewModel
    @StateObject private var faceSession = FaceTrackingSession()
    @StateObject private var sceneManager = PoseSceneManager()
    @EnvironmentObject private var navigation: NavigationState

    init(config: SessionConfig) {
        self.config = config
        _sessionVM = StateObject(wrappedValue: SessionViewModel(config: config))
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            SceneKitView(scene: sceneManager.scene, faceSession: faceSession)
                .ignoresSafeArea()

            VStack {
                TimerOverlay(
                    secondsRemaining: sessionVM.secondsRemaining,
                    duration: config.duration,
                    poseNumber: sessionVM.currentPoseIndex + 1,
                    totalPoses: sessionVM.poseCount
                )
                .padding(.top, 60)

                Spacer()

                if !faceSession.isSupported {
                    Label("Face tracking unavailable on this device", systemImage: "exclamationmark.triangle")
                        .font(.caption2)
                        .foregroundStyle(.yellow.opacity(0.7))
                        .padding(.bottom, 8)
                }

                Text("Tap anywhere for next pose")
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.35))
                    .padding(.bottom, 24)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            sessionVM.advancePose()
        }
        .onAppear {
            UIApplication.shared.isIdleTimerDisabled = true
            sceneManager.loadPose(sessionVM.currentPose)
            faceSession.start()
            sessionVM.start()
        }
        .onDisappear {
            UIApplication.shared.isIdleTimerDisabled = false
            faceSession.stop()
            sessionVM.stop()
        }
        .onChange(of: sessionVM.currentPoseIndex) { _, _ in
            sceneManager.loadPose(sessionVM.currentPose)
        }
        .onChange(of: sessionVM.isComplete) { _, complete in
            if complete {
                navigation.push(.sessionComplete(result: sessionVM.result))
            }
        }
        .navigationBarHidden(true)
        .statusBarHidden(true)
    }
}
