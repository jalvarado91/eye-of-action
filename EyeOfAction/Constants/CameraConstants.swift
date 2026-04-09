import Foundation

enum CameraConstants {
    /// Total horizontal orbit range (±azimuthRange/2 radians from center)
    static let azimuthRange: Float   = .pi * 0.6     // ±54°

    /// Total vertical orbit range
    static let elevationRange: Float = .pi * 0.25    // ±22.5°

    /// Distance of camera from model origin
    static let baseRadius: Float     = 3.5

    /// Camera lerp factor — controls smoothing speed. Tune on device (0.05–0.15)
    static let lerpFactor: Float     = 0.08

    /// Seconds without a face detection before camera drifts back to neutral
    static let faceTimeout: Double   = 1.5

    /// Default camera look-at point (roughly chest height of a 2m model)
    static let lookAtY: Float        = 1.0
}
