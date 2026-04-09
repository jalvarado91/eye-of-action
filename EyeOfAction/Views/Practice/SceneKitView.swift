import SwiftUI
import SceneKit

/// UIViewRepresentable wrapping SCNView.
///
/// The Coordinator is a `CameraController` that acts as `SCNSceneRendererDelegate`,
/// reading face tracking data every frame and lerping the camera position.
struct SceneKitView: UIViewRepresentable {
    let scene: SCNScene
    let faceSession: FaceTrackingSession

    func makeCoordinator() -> CameraController {
        CameraController(faceSession: faceSession, scene: scene)
    }

    func makeUIView(context: Context) -> SCNView {
        let view = SCNView()
        view.scene = scene
        view.delegate = context.coordinator
        view.pointOfView = context.coordinator.cameraNode
        view.backgroundColor = .black
        view.rendersContinuously = true
        view.antialiasingMode = .multisampling4X
        view.allowsCameraControl = false   // face tracking drives the camera; disable touch gestures
        view.showsStatistics = false
        return view
    }

    func updateUIView(_ uiView: SCNView, context: Context) {
        // Scene updates (pose changes) are made directly on the SCNScene;
        // no rebuild needed here.
    }
}
