import Foundation

struct Pose: Identifiable, Hashable {
    let id: String
    let name: String
    /// Filename without extension, relative to Resources/Models/ (e.g. "pose_standing_01")
    let filename: String
    let category: PoseCategory
}

enum PoseCategory: String, Hashable {
    case figures
}
