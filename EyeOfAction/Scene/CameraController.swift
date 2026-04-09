import SceneKit
import QuartzCore

/// SCNSceneRendererDelegate that orbits the SceneKit camera based on face tracking data.
///
/// Called on SceneKit's rendering thread (not the main thread).
/// Reads face position via `FaceTrackingSession.currentFace()` which is protected by a lock.
final class CameraController: NSObject, SCNSceneRendererDelegate {
    let cameraNode: SCNNode
    private let faceSession: FaceTrackingSession
    private var lastFaceSeenAt: CFTimeInterval = 0

    init(faceSession: FaceTrackingSession, scene: SCNScene) {
        self.faceSession = faceSession

        let node = SCNNode()
        node.camera = SCNCamera()
        node.camera?.zNear = 0.1
        node.camera?.zFar = 100
        node.camera?.fieldOfView = 50

        // Default position: slightly above center, directly in front
        let defaultPos = faceToCamera(nx: 0, ny: 0)
        node.position = defaultPos
        node.look(at: SCNVector3(0, CameraConstants.lookAtY, 0))

        scene.rootNode.addChildNode(node)
        self.cameraNode = node
    }

    // MARK: - SCNSceneRendererDelegate

    func renderer(_ renderer: SCNSceneRenderer, updateAtTime time: TimeInterval) {
        let face = faceSession.currentFace()
        let nx: Float
        let ny: Float

        if face.isTracking {
            nx = face.x
            ny = face.y
            lastFaceSeenAt = time
        } else {
            // Gradually return to neutral when face is lost
            let elapsed = time - lastFaceSeenAt
            let returnProgress = Float(min(elapsed / CameraConstants.faceTimeout, 1.0))
            nx = face.x * (1 - returnProgress)
            ny = face.y * (1 - returnProgress)
        }

        let target = faceToCamera(nx: nx, ny: ny)
        cameraNode.position = cameraNode.position.lerp(to: target, t: CameraConstants.lerpFactor)
        cameraNode.look(at: SCNVector3(0, CameraConstants.lookAtY, 0))
    }
}
