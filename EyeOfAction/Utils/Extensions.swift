import Foundation
import SceneKit

extension Comparable {
    func clamped(to range: ClosedRange<Self>) -> Self {
        max(range.lowerBound, min(range.upperBound, self))
    }
}

extension SCNVector3 {
    /// Linear interpolation toward `target` by factor `t` (0 = no movement, 1 = snap to target).
    func lerp(to target: SCNVector3, t: Float) -> SCNVector3 {
        SCNVector3(
            x + (target.x - x) * t,
            y + (target.y - y) * t,
            z + (target.z - z) * t
        )
    }
}
