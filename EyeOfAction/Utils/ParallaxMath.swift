import SceneKit

/// Converts a normalized face position to a camera world-space position orbiting the model.
///
/// - Parameters:
///   - nx: Normalized horizontal face offset in [-1, 1]. Negative = face to the left of frame.
///   - ny: Normalized vertical face offset in [-1, 1]. Negative = face below center.
/// - Returns: Camera position on a sphere around the model origin.
func faceToCamera(nx: Float, ny: Float) -> SCNVector3 {
    // Map face offset to spherical angles
    let azimuth   =  nx * CameraConstants.azimuthRange
    let elevation = .pi / 2.0 - ny * CameraConstants.elevationRange

    let r = CameraConstants.baseRadius
    let x = r * sin(elevation) * sin(azimuth)
    let y = r * cos(elevation) + CameraConstants.lookAtY   // offset so camera stays near mid-body
    let z = r * sin(elevation) * cos(azimuth)

    return SCNVector3(x, y, z)
}
