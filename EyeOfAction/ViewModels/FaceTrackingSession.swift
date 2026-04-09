import ARKit
import Foundation

/// Runs an ARKit face tracking session using the TrueDepth front camera.
///
/// Publishes `isTracking` and `isSupported` on the main thread for SwiftUI.
/// Exposes `currentFace()` as a thread-safe call for the SceneKit render loop.
final class FaceTrackingSession: NSObject, ObservableObject, ARSessionDelegate {
    /// Whether the current device supports face tracking (requires TrueDepth / Face ID camera)
    let isSupported: Bool = ARFaceTrackingConfiguration.isSupported

    /// Whether a face is actively being tracked right now
    @Published private(set) var isTracking: Bool = false

    // Thread-safe face data — read by the SceneKit render loop on a background thread
    private var _faceX: Float = 0
    private var _faceY: Float = 0
    private var _isTracking: Bool = false
    private let lock = NSLock()

    private let arSession = ARSession()

    override init() {
        super.init()
        arSession.delegate = self
    }

    // MARK: - Public API

    func start() {
        guard isSupported else { return }
        arSession.run(ARFaceTrackingConfiguration())
    }

    func stop() {
        arSession.pause()
        lock.lock()
        _isTracking = false
        lock.unlock()
        DispatchQueue.main.async { self.isTracking = false }
    }

    /// Thread-safe read of the latest face position. Safe to call from the SceneKit render loop.
    func currentFace() -> (x: Float, y: Float, isTracking: Bool) {
        lock.lock()
        defer { lock.unlock() }
        return (_faceX, _faceY, _isTracking)
    }

    // MARK: - ARSessionDelegate

    func session(_ session: ARSession, didUpdate anchors: [ARAnchor]) {
        guard let face = anchors.compactMap({ $0 as? ARFaceAnchor }).first else { return }

        // face.transform.columns.3 is the face's position in camera space (meters).
        // Dividing x/y by |z| gives the angular offset, normalized to roughly [-1, 1]
        // at typical drawing distances (~30–70 cm).
        let col = face.transform.columns.3
        let z = max(abs(col.z), 0.1)
        let nx = (col.x / z).clamped(to: -1...1)
        let ny = (col.y / z).clamped(to: -1...1)

        lock.lock()
        _faceX = nx
        _faceY = ny
        _isTracking = true
        lock.unlock()

        DispatchQueue.main.async { self.isTracking = true }
    }

    func session(_ session: ARSession, didRemove anchors: [ARAnchor]) {
        guard anchors.contains(where: { $0 is ARFaceAnchor }) else { return }

        lock.lock()
        _isTracking = false
        lock.unlock()

        DispatchQueue.main.async { self.isTracking = false }
    }

    func session(_ session: ARSession, didFailWithError error: Error) {
        lock.lock()
        _isTracking = false
        lock.unlock()

        DispatchQueue.main.async { self.isTracking = false }
    }
}
