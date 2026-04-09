import Foundation

/// All available poses. Add entries here as you export DAE files from Mixamo/Blender.
/// If the corresponding file doesn't exist in Resources/Models/, a placeholder figure is shown.
let allPoses: [Pose] = [
    Pose(id: "standing_01",     name: "Standing — Neutral",      filename: "pose_standing_01",     category: .figures),
    Pose(id: "standing_02",     name: "Standing — Arms Up",      filename: "pose_standing_02",     category: .figures),
    Pose(id: "standing_03",     name: "Standing — 3/4 View",     filename: "pose_standing_03",     category: .figures),
    Pose(id: "seated_01",       name: "Seated — Forward",        filename: "pose_seated_01",       category: .figures),
    Pose(id: "seated_02",       name: "Seated — Side",           filename: "pose_seated_02",       category: .figures),
    Pose(id: "reclining_01",    name: "Reclining",               filename: "pose_reclining_01",    category: .figures),
    Pose(id: "contrapposto_01", name: "Contrapposto",            filename: "pose_contrapposto_01", category: .figures),
    Pose(id: "action_01",       name: "Action — Running",        filename: "pose_action_01",       category: .figures),
    Pose(id: "action_02",       name: "Action — Throwing",       filename: "pose_action_02",       category: .figures),
    Pose(id: "action_03",       name: "Action — Reaching",       filename: "pose_action_03",       category: .figures),
]
